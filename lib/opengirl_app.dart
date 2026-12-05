import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:http/http.dart' as http;
import 'package:package_info_plus/package_info_plus.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'l10n/generated/app_localizations.dart';
import 'services/engine_bundle.dart';
import 'services/extractor_runner.dart';
import 'services/version_checker.dart';
import 'services/window_controller.dart';
import 'state/installer_store.dart';
import 'state/navigation_store.dart';
import 'state/settings_store.dart';
import 'state/version_store.dart';
import 'theme/app_theme.dart';
import 'views/shell/app_shell.dart';

typedef FolderPicker = Future<String?> Function();

// coverage:ignore-start
Future<String?> pickFolderWithSystemDialog() =>
    FilePicker.platform.getDirectoryPath();
// coverage:ignore-end

class OpengirlApp extends StatelessWidget {
  const OpengirlApp({
    super.key,
    required this.prefs,
    this.httpClient,
    this.window,
    this.packageInfo,
    this.showTopBar,
    this.pickFolder,
    this.extractorRunner,
  });

  final SharedPreferences prefs;
  final http.Client? httpClient;
  final WindowController? window;
  final PackageInfo? packageInfo;
  final bool? showTopBar;
  final FolderPicker? pickFolder;
  final ExtractorRunner? extractorRunner;

  // coverage:ignore-start
  static Future<OpengirlApp> bootstrap() async => OpengirlApp(
    prefs: await SharedPreferences.getInstance(),
    httpClient: http.Client(),
    window: defaultWindowController(),
    packageInfo: await PackageInfo.fromPlatform(),
    pickFolder: pickFolderWithSystemDialog,
  );

  // coverage:ignore-end

  @override
  Widget build(BuildContext context) {
    final client = httpClient ?? http.Client();
    final settings = SettingsStore(prefs)..restore();
    return MultiProvider(
      providers: [
        Provider<VersionChecker>.value(value: VersionChecker(client)),
        Provider<ExtractorRunner>.value(
          value:
              extractorRunner ?? ProcessExtractorRunner(engine: EngineBundle()),
        ),
        Provider<FolderPicker>.value(
          value: pickFolder ?? pickFolderWithSystemDialog,
        ),
        ChangeNotifierProvider<SettingsStore>.value(value: settings),
        ChangeNotifierProvider<NavigationStore>(
          create: (_) => NavigationStore(),
        ),
        ChangeNotifierProvider<InstallerStore>(
          create: (c) => InstallerStore(runner: c.read<ExtractorRunner>()),
        ),
        ChangeNotifierProvider<VersionStore>(
          create: (c) =>
              VersionStore(c.read<VersionChecker>(), info: packageInfo),
        ),
      ],
      child: Builder(
        builder: (context) {
          final settings = context.watch<SettingsStore>();
          return MaterialApp(
            title: 'Opengirl',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light(),
            darkTheme: AppTheme.dark(),
            themeMode: settings.themeMode,
            locale: settings.locale,
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            home: AppShell(
              window: window ?? const NullWindowController(),
              showTopBar: showTopBar,
            ),
          );
        },
      ),
    );
  }
}
