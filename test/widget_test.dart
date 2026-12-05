import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:opengirl/models/extraction.dart';
import 'package:opengirl/opengirl_app.dart';
import 'package:opengirl/state/navigation_store.dart';
import 'package:opengirl/views/app_pages.dart';
import 'package:opengirl/views/install_page.dart';
import 'package:opengirl/views/settings_page.dart';
import 'package:opengirl/views/shell/app_shell.dart';
import 'package:opengirl/views/shell/top_bar.dart';

import 'harness.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('top bar buttons call window controller', (tester) async {
    final window = FakeWindow();
    await pumpBed(tester, Scaffold(body: TopBar(window: window)));
    final lights = find.byType(InkWell);
    await tester.tap(lights.at(0));
    await tester.tap(lights.at(1));
    await tester.tap(lights.at(2));
    await tester.pump();
    expect(window.log, containsAll(['close', 'minimize', 'maximize']));
  });

  testWidgets('shell shows sidebar rows and navigates', (tester) async {
    final bed = await pumpBed(
      tester,
      AppShell(window: FakeWindow(), showTopBar: true),
    );
    expect(find.text('Source'), findsWidgets);
    await tester.tap(find.text('Settings').first);
    await tester.pump();
    expect(bed.nav.page, AppPage.settings);
    await tester.tap(find.text('Install').first);
    await tester.pump();
    expect(bed.nav.page, AppPage.install);
  });

  testWidgets('shell renders selected source state', (tester) async {
    final bed = await pumpBed(
      tester,
      AppShell(window: FakeWindow(), showTopBar: true),
    );
    bed.installer.sourcePath = '/tmp/repack';
    bed.installer.scan = scanFor('/tmp/repack');
    bed.installer.setOverwriteExisting(false);
    await tester.pump();
    expect(find.text('Repack detected'), findsOneWidget);
    expect(find.text('Continue to destination'), findsOneWidget);
  });

  testWidgets('destination page renders diagnostics', (tester) async {
    final bed = await pumpBed(
      tester,
      AppShell(window: FakeWindow(), showTopBar: true),
    );
    bed.nav.goTo(AppPage.destination);
    bed.installer.scan = scanFor('/tmp/repack');
    bed.installer.destinationPath = '/tmp/out';
    bed.installer.setOverwriteExisting(true);
    await tester.pump();
    expect(find.text('Diagnostics'), findsOneWidget);
    expect(find.text('Continue to install'), findsOneWidget);
  });

  testWidgets('install page runs extraction', (tester) async {
    final runner = FakeRunner(
      lines: ['Checking fg-01.bin', '1 files Data/a.bin', 'Verifying files'],
    );
    final bed = await pumpBed(
      tester,
      const Scaffold(body: InstallPage()),
      runner: runner,
    );
    bed.installer.sourcePath = '/tmp/repack';
    bed.installer.scan = scanFor('/tmp/repack');
    bed.installer.destinationPath = '/tmp/out';
    bed.installer.setOverwriteExisting(false);
    await tester.pump();
    await tester.tap(find.text('Install').last);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    expect(bed.installer.phase, InstallPhase.complete);
    expect(bed.installer.logs, isNotEmpty);
    await tester.tap(find.text('Copy log'));
    await tester.pump();
    await tester.tap(find.text('Clear'));
    await tester.pump();
    expect(bed.installer.logs, isEmpty);
  });

  testWidgets('settings page changes language and theme', (tester) async {
    final bed = await pumpBed(tester, const Scaffold(body: SettingsPage()));
    expect(find.text('Settings'), findsWidgets);
    await tester.tap(find.byType(DropdownButton<Locale?>));
    await tester.pump();
    await tester.tap(find.text('Русский').last);
    await tester.pump();
    expect(bed.settings.locale, const Locale('ru'));
    await tester.tap(find.byType(DropdownButton<ThemeMode>));
    await tester.pump();
    await tester.tap(find.text('Dark').last);
    await tester.pump();
    expect(bed.settings.themeMode, ThemeMode.dark);
  });

  test('navigation store only notifies on changes', () {
    final nav = NavigationStore();
    var count = 0;
    nav.addListener(() => count++);
    nav.goTo(AppPage.source);
    expect(count, 0);
    nav.goTo(AppPage.install);
    expect(count, 1);
  });

  testWidgets('full app builds and shell appears', (tester) async {
    await TestBed.initPrefs();
    tester.view.physicalSize = const Size(960, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final runner = FakeRunner();
    await tester.pumpWidget(
      OpengirlApp(
        prefs: TestBed.prefsInstance!,
        extractorRunner: runner,
        pickFolder: () async => '/tmp/picked',
        window: FakeWindow(),
        showTopBar: true,
      ),
    );
    await tester.pump();
    expect(find.text('Source'), findsWidgets);
    await tester.tap(find.text('Settings').first);
    await tester.pump();
    expect(find.text('Check for updates'), findsOneWidget);
  });
}
