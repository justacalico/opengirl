import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:golden_toolkit/golden_toolkit.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:opengirl/l10n/generated/app_localizations.dart';
import 'package:opengirl/models/extraction.dart';
import 'package:opengirl/models/repack.dart';
import 'package:opengirl/services/repack_scanner.dart';
import 'package:opengirl/opengirl_app.dart';
import 'package:opengirl/services/extractor_runner.dart';
import 'package:opengirl/services/external_process.dart';
import 'package:opengirl/services/version_checker.dart';
import 'package:opengirl/services/window_controller.dart';
import 'package:opengirl/state/installer_store.dart';
import 'package:opengirl/state/navigation_store.dart';
import 'package:opengirl/state/settings_store.dart';
import 'package:opengirl/state/version_store.dart';
import 'package:opengirl/theme/app_theme.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FakeScanner extends RepackScanner {
  final scans = <String, RepackScan>{};
  final failures = <String>{};

  @override
  Future<RepackScan> scan(String rootPath) async {
    if (failures.contains(rootPath)) {
      throw FileSystemException('missing', rootPath);
    }
    final found = scans[rootPath];
    if (found != null) return found;
    return scanFor(rootPath, valid: false);
  }
}

RepackScan scanFor(String root, {bool valid = true}) => RepackScan(
  rootPath: root,
  setupPath: valid ? '$root/setup.exe' : null,
  volumes: valid
      ? [
          ArchiveVolume(
            name: 'fg-01.bin',
            path: '$root/fg-01.bin',
            size: 1024,
            optional: false,
          ),
        ]
      : const [],
  checksumFiles: valid ? const ['MD5/fitgirl-bins.md5'] : const [],
  listedVolumeNames: valid ? const {'fg-01.bin'} : const {},
);

class FakeRunner implements ExtractorRunner {
  FakeRunner({this.exitCode = 0, this.lines = const []});

  final int exitCode;
  final List<String> lines;
  final calls = <String>[];
  bool cancelled = false;

  @override
  Future<ExtractionPlan> analyze(String packDir) async {
    calls.add('analyze:$packDir');
    return const ExtractionPlan(
      totalFiles: 4,
      unpackedBytes: 4096,
      packedBytes: 1024,
    );
  }

  @override
  Stream<ExtractorLine> extract(String packDir, String destinationDir) async* {
    calls.add('extract:$packDir:$destinationDir');
    for (final line in lines) {
      yield ExtractorLine(line);
    }
    yield ExtractorLine('', exitCode: exitCode);
  }

  @override
  Future<void> cancel() async {
    cancelled = true;
  }
}

class FakeWindow implements WindowController {
  final log = <String>[];
  bool maximized = false;

  @override
  Future<void> close() async => log.add('close');
  @override
  Future<void> minimize() async => log.add('minimize');
  @override
  Future<void> maximize() async {
    log.add('maximize');
    maximized = true;
  }

  @override
  Future<void> restore() async {
    log.add('restore');
    maximized = false;
  }

  @override
  Future<bool> isMaximized() async => maximized;
  @override
  Future<void> startDragging() async => log.add('drag');
}

class TestBed {
  TestBed({http.Client? client, FakeRunner? runner})
    : client = client ?? MockClient((req) async => http.Response('[]', 200)),
      runner = runner ?? FakeRunner() {
    settings = SettingsStore(prefs)..restore();
  }

  static SharedPreferences? prefsInstance;
  SharedPreferences get prefs => prefsInstance!;
  final http.Client client;
  final FakeRunner runner;
  late final SettingsStore settings;
  final nav = NavigationStore();
  final scanner = FakeScanner();
  bool destinationUsableResult = true;
  late final installer = InstallerStore(
    scanner: scanner,
    runner: runner,
    destinationProbe: (_, _) async => destinationUsableResult,
  );
  late final version = VersionStore(
    VersionChecker(client),
    info: PackageInfo(
      appName: 'Opengirl',
      packageName: 'gitlab.httpanimations.opengirl',
      version: '0.1.0',
      buildNumber: '1',
      buildSignature: '',
    ),
  );

  static Future<void> initPrefs([Map<String, Object> values = const {}]) async {
    SharedPreferences.setMockInitialValues(values);
    prefsInstance = await SharedPreferences.getInstance();
  }

  Widget wrap(
    Widget child, {
    Locale? locale,
    ThemeMode mode = ThemeMode.light,
  }) => MultiProvider(
    providers: [
      Provider<VersionChecker>.value(value: VersionChecker(client)),
      Provider<ExtractorRunner>.value(value: runner),
      Provider<FolderPicker>.value(value: () async => '/tmp/picked'),
      ChangeNotifierProvider<SettingsStore>.value(value: settings),
      ChangeNotifierProvider<NavigationStore>.value(value: nav),
      ChangeNotifierProvider<InstallerStore>.value(value: installer),
      ChangeNotifierProvider<VersionStore>.value(value: version),
    ],
    child: MaterialApp(
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: mode,
      locale: locale ?? const Locale('en', 'GB'),
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      home: child,
    ),
  );
}

Future<TestBed> pumpBed(
  WidgetTester tester,
  Widget child, {
  Locale? locale,
  ThemeMode mode = ThemeMode.light,
  Size size = const Size(960, 640),
  FakeRunner? runner,
  http.Client? client,
}) async {
  await TestBed.initPrefs();
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final bed = TestBed(runner: runner, client: client);
  await tester.pumpWidget(bed.wrap(child, locale: locale, mode: mode));
  await tester.pump();
  return bed;
}

void mockUrlLauncher() {
  TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
      .setMockMethodCallHandler(
        const MethodChannel('plugins.flutter.io/url_launcher'),
        (call) async => true,
      );
}

Future<void> loadTestFonts() => loadAppFonts();

Future<Directory> makeRepack({bool setup = true, bool checksum = true}) async {
  final dir = await Directory.systemTemp.createTemp('opengirl-test-repack');
  if (setup) await File('${dir.path}/setup.exe').writeAsBytes([1]);
  await File('${dir.path}/fg-01.bin').writeAsBytes(List.filled(20, 1));
  await File('${dir.path}/fg-selective-test.bin')
      .writeAsBytes(List.filled(5, 1));
  if (checksum) {
    await Directory('${dir.path}/MD5').create();
    await File('${dir.path}/MD5/fitgirl-bins.md5').writeAsString(
      '0123456789abcdef0123456789abcdef *fg-01.bin\n'
      '0123456789abcdef0123456789abcdef *fg-02.bin\n'
      '0123456789abcdef0123456789abcdef *fg-selective-test.bin\n'
      '0123456789abcdef0123456789abcdef *data1.doi\n',
    );
  }
  return dir;
}

class FakeProcess implements ExternalProcess {
  FakeProcess(this.out, this.err, this.code);

  final String out;
  final String err;
  final int code;
  bool killed = false;

  @override
  Stream<List<int>> get stdout => Stream.value(utf8.encode(out));
  @override
  Stream<List<int>> get stderr => Stream.value(utf8.encode(err));
  @override
  Future<int> get exitCode => Future.value(code);
  @override
  bool kill() {
    killed = true;
    return true;
  }
}

Future<void> pumpIo(WidgetTester tester, [int millis = 20]) async {
  await tester.runAsync(
    () => Future<void>.delayed(Duration(milliseconds: millis)),
  );
  await tester.pump();
}
