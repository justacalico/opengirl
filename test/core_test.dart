import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:opengirl/models/app_update.dart';
import 'package:opengirl/services/engine_bundle.dart';
import 'package:opengirl/services/extractor_runner.dart';
import 'package:opengirl/services/repack_scanner.dart';
import 'package:opengirl/services/version_checker.dart';
import 'package:opengirl/services/wine_locator.dart';
import 'package:opengirl/services/window_controller.dart';
import 'package:opengirl/state/installer_store.dart';
import 'package:opengirl/models/extraction.dart';
import 'package:opengirl/state/settings_store.dart';
import 'package:opengirl/state/version_store.dart';
import 'package:opengirl/utils/format_utils.dart';
import 'package:opengirl/utils/version_utils.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'harness.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('versions parse and compare', () {
    final v = Version.parse('v1.2.3-rc.1+build');
    expect(v.major, 1);
    expect(v.preRelease, 'rc.1');
    expect(v > Version.parse('1.2.2'), isTrue);
    expect(v < Version.parse('1.2.3'), isTrue);
    expect(Version.parse('1.2.3') == Version.parse('1.2.3'), isTrue);
    expect(Version.tryParse('bad'), isNull);
    expect('${Version.parse('2.3.4')}', '2.3.4');
    expect(() => Version.parse('bad'), throwsFormatException);
    expect(Version.parse('1.2.3').hashCode, isNonZero);
  });

  test('format bytes and natural names', () {
    expect(formatBytes(1), '1 B');
    expect(formatBytes(1024), '1.00 KiB');
    expect(formatBytes(11 * 1024), '11.0 KiB');
    expect(formatBytes(200 * 1024), '200 KiB');
    expect(formatBytes(1024 * 1024), '1.00 MiB');
    expect(compareNaturalNames('fg-2.bin', 'fg-10.bin'), lessThan(0));
    expect(compareNaturalNames('aa.bin', 'ab.bin'), lessThan(0));
  });

  test('scanner reads a repack and reports missing volumes', () async {
    final dir = await makeRepack();
    final scan = await const RepackScanner().scan(dir.path);
    expect(scan.valid, isFalse);
    expect(scan.hasSetup, isTrue);
    expect(scan.volumes.length, 2);
    expect(scan.checksumFiles.length, 1);
    expect(scan.missingRequiredVolumes, 1);
    expect(scan.missingOptionalVolumes, 0);
    expect(scan.packedBytes, 25);
    expect(RepackScanner.plainAsciiPath(dir.path), isTrue);
    expect(RepackScanner.plainAsciiPath('é'), isFalse);
    await dir.delete(recursive: true);
  });

  test('scanner accepts complete repack and rejects missing folder', () async {
    final dir = await makeRepack(checksum: false);
    final scan = await const RepackScanner().scan(dir.path);
    expect(scan.valid, isTrue);
    await expectLater(
      const RepackScanner().scan('${dir.path}/missing'),
      throwsA(isA<FileSystemException>()),
    );
    final noSetup = await makeRepack(setup: false, checksum: false);
    expect((await const RepackScanner().scan(noSetup.path)).valid, isFalse);
    await dir.delete(recursive: true);
    await noSetup.delete(recursive: true);
  });

  test('engine bundle verifies and writes executable', () async {
    final bytes = await File('assets/engine/fitgirl-extractor.exe')
        .readAsBytes();
    final bundle = EngineBundle(
      assetLoader: (_) async => ByteData.view(bytes.buffer),
      tempRoot: await Directory.systemTemp.createTemp('engine-root'),
    );
    final exe = await bundle.prepare();
    expect(await exe.exists(), isTrue);
    expect(await bundle.prepare(), exe);
    final bad = EngineBundle(
      assetLoader: (_) async => ByteData.view(Uint8List(1).buffer),
      tempRoot: await Directory.systemTemp.createTemp('engine-root'),
    );
    await expectLater(bad.prepare(), throwsStateError);
  });

  test('wine locator chooses native or configured executable', () {
    expect(const WineLocator(isWindows: true).executable(), isNull);
    expect(
      const WineLocator(
        isWindows: false,
        environment: {'WINE': 'wine64'},
      ).executable(),
      'wine64',
    );
    expect(
      const WineLocator(isWindows: false, environment: {}).executable(),
      'wine',
    );
  });

  test('extractor parses list output and streams extraction', () async {
    final processes = <FakeProcess>[
      FakeProcess('    2 files, 3 MB unpacked, 1 MB packed\n\n', 'warn\n', 0),
      FakeProcess('Checking fg-01.bin\n1 files Data/a.bin\n', '', 0),
    ];
    final calls = <List<String>>[];
    final runner = ProcessExtractorRunner(
      engine: EngineBundle(
        assetLoader: (_) async => ByteData.view(
          (await File(
            'assets/engine/fitgirl-extractor.exe',
          ).readAsBytes()).buffer,
        ),
      ),
      wineLocator: const WineLocator(isWindows: true),
      isWindows: true,
      processFactory: (exe, args, {environment}) async {
        calls.add([exe, ...args]);
        return processes.removeAt(0);
      },
    );
    final plan = await runner.analyze('/pack');
    expect(plan.totalFiles, 2);
    expect(plan.unpackedBytes, 3 * 1024 * 1024);
    final lines = await runner.extract('/pack', '/out').toList();
    expect(lines.any((line) => line.text.contains('Checking')), isTrue);
    expect(lines.last.exitCode, 0);
    expect(calls[0].join(' '), contains('--list'));
    await runner.cancel();
  });

  test('version checker finds highest semver release', () async {
    final body = jsonEncode([
      {'tag_name': 'v0.2.0'},
      {'tag_name': 'junk'},
      {'tag_name': 'v0.10.0'},
    ]);
    final checker = VersionChecker(
      MockClient((req) async => http.Response(body, 200)),
    );
    final latest = await checker.latestRelease();
    expect(latest!.version, Version.parse('0.10.0'));
    expect(latest.url, contains('/releases/v0.10.0'));
    final bad = VersionChecker(
      MockClient((req) async => http.Response('', 500)),
    );
    await expectLater(bad.latestRelease(), throwsException);
  });

  test('version store reports update states', () async {
    final body = jsonEncode([
      {'tag_name': 'v0.2.0'},
    ]);
    final store = VersionStore(
      VersionChecker(MockClient((req) async => http.Response(body, 200))),
      info: PackageInfo(
        appName: 'x',
        packageName: 'x',
        version: '0.1.0',
        buildNumber: '1',
        buildSignature: '',
      ),
    );
    await Future.wait([store.check(), store.check()]);
    expect(store.result, UpdateCheckResult.updateAvailable);
    final failing = VersionStore(
      VersionChecker(MockClient((req) async => http.Response('', 500))),
      info: PackageInfo(
        appName: 'x',
        packageName: 'x',
        version: '0.1.0',
        buildNumber: '1',
        buildSignature: '',
      ),
    );
    await failing.check();
    expect(failing.result, UpdateCheckResult.failed);
  });

  test('settings restore and persist choices', () async {
    SharedPreferences.setMockInitialValues({
      'app.locale': 'zh_Hans',
      'app.theme': 'dark',
      'installer.source': '/in',
      'installer.destination': '/out',
    });
    final prefs = await SharedPreferences.getInstance();
    final store = SettingsStore(prefs)..restore();
    expect(store.locale, const Locale('zh', 'Hans'));
    expect(store.themeMode, ThemeMode.dark);
    expect(store.sourceDir, '/in');
    await store.setLocale(null);
    expect(prefs.getString('app.locale'), isNull);
    await store.setThemeMode(ThemeMode.light);
    expect(prefs.getString('app.theme'), 'light');
    await store.setSourceDir(null);
    await store.setDestinationDir('/dest');
    expect(prefs.getString('installer.destination'), '/dest');
    await store.setDestinationDir(null);
    expect(prefs.getString('installer.destination'), isNull);
  });

  test('null window controller and installer store operations', () async {
    const window = NullWindowController();
    await window.close();
    await window.minimize();
    await window.maximize();
    await window.restore();
    expect(await window.isMaximized(), isFalse);
    await window.startDragging();

    final scanner = FakeScanner();
    scanner.scans['/pack'] = scanFor('/pack');
    final runner = FakeRunner(lines: ['1 files a.bin']);
    final store = InstallerStore(scanner: scanner, runner: runner);
    await store.selectSource('/pack');
    expect(store.scan?.valid, isTrue);
    await store.selectDestination('/tmp/out');
    expect(store.destinationPath, '/tmp/out');
    expect(store.progress, isNull);
    store.logs.add('x');
    store.clearLogs();
    expect(store.logs, isEmpty);
    final missing = InstallerStore(scanner: scanner, runner: runner);
    scanner.failures.add('/bad');
    await missing.selectSource('/bad');
    expect(missing.scanError, isNotNull);
    await store.start();
    expect(store.phase, InstallPhase.complete);
    expect(store.progress, isNotNull);
    await store.cancel();
    expect(runner.cancelled, isTrue);
  });
}
