import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:opengirl/models/app_update.dart';
import 'package:opengirl/models/extraction.dart';
import 'package:opengirl/models/repack.dart';
import 'package:opengirl/services/engine_bundle.dart';
import 'package:opengirl/services/extractor_runner.dart';
import 'package:opengirl/services/version_checker.dart';
import 'package:opengirl/services/window_controller.dart';
import 'package:opengirl/services/wine_locator.dart';
import 'package:opengirl/state/installer_store.dart';
import 'package:opengirl/state/settings_store.dart';
import 'package:opengirl/state/version_store.dart';
import 'package:opengirl/utils/format_utils.dart';
import 'package:opengirl/utils/version_utils.dart';
import 'package:opengirl/views/app_pages.dart';
import 'package:opengirl/views/destination_page.dart';
import 'package:opengirl/views/install_page.dart';
import 'package:opengirl/views/shell/app_shell.dart';
import 'package:opengirl/views/settings_page.dart';
import 'package:opengirl/views/shell/top_bar.dart';
import 'package:opengirl/views/source_page.dart';
import 'package:opengirl/widgets/update_check_tile.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'harness.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('small service and utility branches', () async {
    expect(compareNaturalNames('fg-1.bin', 'fg-1.bin'), 0);
    expect(Version.parse('1.0.0-a') < Version.parse('1.0.0-b'), isTrue);
    final checker = VersionChecker(
      MockClient((request) async {
        final page = request.url.queryParameters['page'] ?? '1';
        if (page == '1') {
          return http.Response(
            jsonEncode(List.filled(100, {'tag_name': 'v0.1.0'})),
            200,
          );
        }
        return http.Response('[]', 200);
      }),
    );
    expect(checker.releasesUrl, contains('/-/releases'));
    expect((await checker.latestRelease())?.version, Version.parse('0.1.0'));
    EngineBundle();
    expect(EngineBundle.assetKey, contains('fitgirl-extractor'));
    ProcessExtractorRunner(
      engine: EngineBundle(
        assetLoader: (_) async => ByteData.view(Uint8List(0).buffer),
      ),
      processFactory: (exe, args, {environment}) async =>
          FakeProcess('', '', 0),
    );
    expect(defaultWindowController(), isA<WindowManagerController>());
  });

  test('settings store remaining branches', () async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final store = SettingsStoreForTest(prefs);
    await store.setLocale(const Locale('en', 'GB'));
    expect(prefs.getString('app.locale'), 'en_GB');
    await store.setSourceDir('/source');
    expect(store.sourceDir, '/source');
    await store.setDestinationDir('/dest');
    expect(store.destinationDir, '/dest');
  });

  test('process extractor uses wine command on non-windows hosts', () async {
    final bytes = await File('assets/engine/fitgirl-extractor.exe')
        .readAsBytes();
    final commands = <List<String>>[];
    final runner = ProcessExtractorRunner(
      engine: EngineBundle(
        assetLoader: (_) async => ByteData.view(bytes.buffer),
      ),
      wineLocator: const WineLocatorForTest(),
      isWindows: false,
      processFactory: (exe, args, {environment}) async {
        commands.add([exe, ...args]);
        expect(environment?['WINEDEBUG'], '-all');
        return FakeProcess('x\r1 files, 1 MB unpacked, 1 MB packed\r\n', '', 0);
      },
    );
    final plan = await runner.analyze('/pack');
    expect(plan.totalFiles, 1);
    expect(commands.single.first, 'test-wine');
    expect(commands.single[1], contains('fitgirl-extractor.exe'));
  });

  test(
    'process extractor reports nonzero list exit and missing wine',
    () async {
      final bytes = await File('assets/engine/fitgirl-extractor.exe')
          .readAsBytes();
      EngineBundle bundle() =>
          EngineBundle(assetLoader: (_) async => ByteData.view(bytes.buffer));
      final failing = ProcessExtractorRunner(
        engine: bundle(),
        wineLocator: const WineLocatorForTest(),
        isWindows: false,
        processFactory: (exe, args, {environment}) async =>
            FakeProcess('', '', 7),
      );
      await expectLater(failing.analyze('/pack'), throwsStateError);
      final noWine = ProcessExtractorRunner(
        engine: bundle(),
        wineLocator: const EmptyWineLocator(),
        isWindows: false,
        processFactory: (exe, args, {environment}) async =>
            FakeProcess('', '', 0),
      );
      await expectLater(noWine.analyze('/pack'), throwsStateError);
    },
  );

  test('installer destination and failure states', () async {
    final scanner = FakeScanner();
    scanner.scans['/pack'] = scanFor('/pack');
    final store = InstallerStore(
      scanner: scanner,
      runner: FakeRunner(exitCode: 2),
    );
    await store.selectSource('/pack');
    expect(store.destinationUsable(), completion(isFalse));
    final missing = await Directory.systemTemp.createTemp(
      'opengirl-missing-parent',
    );
    final absent = '${missing.path}/absent';
    store.destinationPath = absent;
    expect(await store.destinationUsable(), isTrue);
    await missing.delete(recursive: true);

    final empty = await Directory.systemTemp.createTemp('opengirl-empty');
    store.destinationPath = empty.path;
    expect(await store.destinationUsable(), isTrue);
    await File('${empty.path}/file').writeAsString('x');
    expect(await store.destinationUsable(), isFalse);
    store.setOverwriteExisting(true);
    expect(await store.destinationUsable(), isTrue);
    await store.start();
    expect(store.phase, InstallPhase.failed);
    await empty.delete(recursive: true);

    final broken = InstallerStore(scanner: scanner, runner: ThrowingRunner());
    broken.scan = scanFor('/pack');
    broken.sourcePath = '/pack';
    broken.destinationPath = '/out';
    await broken.start();
    expect(broken.phase, InstallPhase.failed);
    expect(broken.logs.last, contains('analysis failed'));

    final cancelled = InstallerStore(scanner: scanner, runner: FakeRunner());
    cancelled.scan = scanFor('/pack');
    cancelled.sourcePath = '/pack';
    cancelled.destinationPath = '/out';
    final started = cancelled.start();
    await cancelled.cancel();
    await started;
    expect(cancelled.phase, InstallPhase.cancelled);
  });

  test('installer consume phases and log cap', () async {
    final lines = <String>[
      'Extracting data',
      'Unpacking data',
      ...List.generate(1205, (index) => 'noise $index'),
    ];
    final runner = FakeRunner(lines: lines);
    final store = InstallerStore(runner: runner)
      ..scan = scanFor('/pack')
      ..sourcePath = '/pack'
      ..destinationPath = '/out';
    await store.start();
    expect(store.phase, InstallPhase.complete);
    expect(store.logs.length, 1200);
  });

  testWidgets('top bar drag, double tap and hover', (tester) async {
    final window = FakeWindow();
    await pumpBed(tester, Scaffold(body: TopBar(window: window)));
    expect(
      (tester.widget<TopBar>(find.byType(TopBar))).preferredSize.height,
      38,
    );
    await tester.drag(find.text('Opengirl'), const Offset(20, 0));
    await tester.pump();
    expect(window.log, contains('drag'));
    window.maximized = true;
    await tester.tap(find.text('Opengirl'));
    await tester.pump(const Duration(milliseconds: 40));
    await tester.tap(find.text('Opengirl'));
    await tester.pump();
    expect(window.log, contains('restore'));
    window.maximized = false;
    await tester.tap(find.text('Opengirl'));
    await tester.pump(const Duration(milliseconds: 40));
    await tester.tap(find.text('Opengirl'));
    await tester.pump();
    expect(
      window.log.where((entry) => entry == 'maximize').length,
      greaterThan(0),
    );
    final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
    await mouse.addPointer();
    await mouse.moveTo(tester.getCenter(find.byType(InkWell).first));
    await tester.pump();
    expect(find.byIcon(Icons.close), findsOneWidget);
    await mouse.moveTo(Offset.zero);
    await tester.pump();
    expect(find.byIcon(Icons.close), findsNothing);
    await tester.pump(const Duration(milliseconds: 400));
  });

  testWidgets('narrow shell drawer navigates and desktop getter is read', (
    tester,
  ) async {
    expect(AppShell.isDesktop, isTrue);
    final bed = await pumpBed(
      tester,
      AppShell(window: FakeWindow(), showTopBar: false),
      size: const Size(700, 640),
    );
    expect(find.byType(Drawer), findsNothing);
    final scaffoldState = tester.state<ScaffoldState>(find.byType(Scaffold));
    scaffoldState.openDrawer();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.byType(Drawer), findsOneWidget);
    await tester.tap(find.text('Settings').last);
    await tester.pump();
    expect(bed.nav.page, AppPage.settings);
  });

  testWidgets('source page interactions scan, browse and warn', (tester) async {
    final bed = await pumpBed(tester, const Scaffold(body: SourcePage()));
    bed.scanner.scans['/tmp/picked'] = scanFor('/tmp/picked');
    bed.scanner.scans['/tmp/repack'] = scanFor('/tmp/repack');
    await tester.enterText(find.byType(TextField), '/tmp/repack');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pump();
    await tester.pump();
    expect(bed.installer.scan?.valid, isTrue);
    await tester.tap(find.text('Continue to destination'));
    await tester.pump();
    expect(bed.nav.page, AppPage.destination);
    bed.nav.goTo(AppPage.source);
    await tester.pump();
    await tester.enterText(find.byType(TextField), '/tmp/picked');
    await tester.tap(find.text('Rescan'));
    await tester.pump();
    await tester.pump();
    expect(bed.installer.sourcePath, '/tmp/picked');
    await tester.tap(find.text('Browse…'));
    await tester.pump();
    await tester.pump();
    expect(bed.installer.scan?.valid, isTrue);

    bed.installer.scan = RepackScan(
      rootPath: '/tmp/é',
      setupPath: '/tmp/é/setup.exe',
      volumes: const [
        ArchiveVolume(
          name: 'fg-01.bin',
          path: '/tmp/é/fg-01.bin',
          size: 1,
          optional: false,
        ),
      ],
      checksumFiles: const [],
      listedVolumeNames: const {'fg-01.bin', 'fg-02.bin'},
    );
    bed.installer.sourcePath = '/tmp/é';
    bed.installer.setOverwriteExisting(false);
    await tester.pump();
    expect(find.textContaining('plain ASCII'), findsOneWidget);
    expect(find.textContaining('listed volumes are missing'), findsOneWidget);

    bed.installer.scan = RepackScan(
      rootPath: '/tmp/repack',
      setupPath: '/tmp/repack/setup.exe',
      volumes: const [
        ArchiveVolume(
          name: 'fg-01.bin',
          path: '/tmp/repack/fg-01.bin',
          size: 1,
          optional: false,
        ),
      ],
      checksumFiles: const [],
      listedVolumeNames: const {'fg-01.bin', 'fg-selective-extra.bin'},
    );
    bed.installer.setOverwriteExisting(false);
    await tester.pump();
    expect(find.textContaining('optional volumes are missing'), findsOneWidget);

    bed.installer.scan = scanFor('/tmp/repack', valid: false);
    bed.installer.scanError = null;
    bed.installer.setOverwriteExisting(false);
    await tester.pump();
    expect(find.text('No supported repack found'), findsWidgets);

    bed.installer.scan = null;
    bed.installer.scanError = FileSystemException('bad', '/bad');
    bed.installer.setOverwriteExisting(false);
    await tester.pump();
    expect(find.text('Could not scan this folder'), findsOneWidget);

    bed.installer.scanning = true;
    bed.installer.scan = null;
    bed.installer.scanError = null;
    bed.installer.setOverwriteExisting(false);
    await tester.pump();
    expect(find.text('Scanning…'), findsOneWidget);
  });

  testWidgets('destination interactions validate and navigate', (tester) async {
    final bed = await pumpBed(tester, const Scaffold(body: DestinationPage()));
    bed.scanner.scans['/tmp/repack'] = scanFor('/tmp/repack');
    bed.installer.scan = scanFor('/tmp/repack');
    bed.installer.sourcePath = '/tmp/repack';
    bed.installer.plan = const ExtractionPlan(
      totalFiles: 2,
      unpackedBytes: 2048,
      packedBytes: 1024,
    );
    bed.installer.setOverwriteExisting(false);
    const out = '/tmp/destination-ui';
    await tester.enterText(find.byType(TextField), out);
    await tester.pump();
    expect(bed.installer.destinationPath, out);
    await tester.tap(find.byType(Checkbox));
    await tester.pump();
    expect(bed.installer.overwriteExisting, isTrue);
    await tester.tap(find.text('Browse…'));
    await tester.pump();
    await tester.pump();
    expect(bed.installer.destinationPath, '/tmp/picked');
    await tester.tap(find.text('Back to source'));
    await tester.pump();
    expect(bed.nav.page, AppPage.source);

    bed.nav.goTo(AppPage.destination);
    bed.installer.destinationPath = out;
    bed.installer.setOverwriteExisting(false);
    await tester.pump();
    await tester.tap(find.text('Continue to install'));
    await tester.pump();
    await tester.pump();
    await tester.pump();
    expect(bed.nav.page, AppPage.install);
    bed.destinationUsableResult = false;
    bed.nav.goTo(AppPage.destination);
    await tester.pump();
    await tester.tap(find.text('Continue to install'));
    await tester.pump();
    await tester.pump();
    await tester.pump();
    expect(find.text('Destination is not empty'), findsOneWidget);
  });

  testWidgets('install page exposes running, failure and open states', (
    tester,
  ) async {
    mockUrlLauncher();
    final bed = await pumpBed(tester, const Scaffold(body: InstallPage()));
    bed.installer.scan = scanFor('/pack');
    bed.installer.sourcePath = '/pack';
    bed.installer.destinationPath = '/out';
    bed.installer.plan = const ExtractionPlan(
      totalFiles: 4,
      unpackedBytes: 4096,
      packedBytes: 1000,
    );
    bed.installer.phase = InstallPhase.extracting;
    bed.installer.setOverwriteExisting(false);
    await tester.pump();
    expect(find.text('0 of 4 files'), findsOneWidget);
    expect(find.text('Cancel'), findsOneWidget);
    await tester.tap(find.text('Cancel'));
    await tester.pump();
    expect(bed.runner.cancelled, isTrue);

    for (final phase in [
      InstallPhase.preparing,
      InstallPhase.listing,
      InstallPhase.checking,
      InstallPhase.verifying,
      InstallPhase.failed,
      InstallPhase.cancelled,
      InstallPhase.complete,
    ]) {
      bed.installer.phase = phase;
      bed.installer.setOverwriteExisting(false);
      await tester.pump();
    }
    expect(find.text('Installation complete'), findsWidgets);
    await tester.tap(find.text('Open folder'));
    await tester.pump();

    bed.installer.phase = InstallPhase.failed;
    bed.installer.setOverwriteExisting(false);
    await tester.pump();
    expect(find.text('Install again'), findsOneWidget);
  });

  testWidgets('update tile renders every result and opens links', (
    tester,
  ) async {
    mockUrlLauncher();
    Future<VersionStore> pumpWithResponse(String body, int status) async {
      final bed = await pumpBed(
        tester,
        const Scaffold(body: UpdateCheckTile()),
        client: MockClient((request) async => http.Response(body, status)),
      );
      await tester.tap(find.text('Check for updates'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 30));
      return bed.version;
    }

    var store = await pumpWithResponse('[]', 200);
    expect(store.result, UpdateCheckResult.upToDate);
    expect(find.text('Opengirl is up to date'), findsOneWidget);

    store = await pumpWithResponse('x', 500);
    expect(store.result, UpdateCheckResult.failed);
    expect(find.text('Could not check for updates'), findsOneWidget);

    store = await pumpWithResponse('[{"tag_name":"v9.9.9"}]', 200);
    expect(store.result, UpdateCheckResult.updateAvailable);
    expect(find.text('View release'), findsOneWidget);
    await tester.tap(find.text('View release'));
    await tester.tap(find.text('All releases'));
    await tester.pump();
  });
  testWidgets('settings shows native windows extraction copy on windows', (
    tester,
  ) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.windows;
    await pumpBed(tester, const Scaffold(body: SettingsPage()));
    expect(find.text('Native Windows extraction'), findsOneWidget);
    debugDefaultTargetPlatformOverride = null;
  });
}

class SettingsStoreForTest extends SettingsStore {
  SettingsStoreForTest(super.prefs);
}

class WineLocatorForTest extends WineLocator {
  const WineLocatorForTest();

  @override
  String? executable() => 'test-wine';
}

class EmptyWineLocator extends WineLocator {
  const EmptyWineLocator();

  @override
  String? executable() => '';
}

class ThrowingRunner implements ExtractorRunner {
  @override
  Future<ExtractionPlan> analyze(String packDir) =>
      throw StateError('analysis failed');

  @override
  Stream<ExtractorLine> extract(String packDir, String destinationDir) =>
      const Stream.empty();

  @override
  Future<void> cancel() async {}
}
