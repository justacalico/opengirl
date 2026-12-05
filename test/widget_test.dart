import 'dart:io';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:opengirl/models/extraction.dart';
import 'package:opengirl/state/navigation_store.dart';
import 'package:opengirl/views/app_pages.dart';
import 'package:opengirl/views/destination_page.dart';
import 'package:opengirl/views/install_page.dart';
import 'package:opengirl/views/settings_page.dart';
import 'package:opengirl/views/shell/app_shell.dart';
import 'package:opengirl/views/shell/top_bar.dart';
import 'package:opengirl/views/source_page.dart';

import 'harness.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('top bar buttons and drag call window controller', (
    tester,
  ) async {
    final window = FakeWindow();
    await pumpBed(tester, Scaffold(body: TopBar(window: window)));
    final lights = find.byType(InkWell);
    await tester.tap(lights.at(0));
    await tester.tap(lights.at(1));
    await tester.tap(lights.at(2));
    await tester.pump();
    expect(window.log, containsAll(['close', 'minimize', 'maximize']));
    final gesture = find.descendant(
      of: find.byType(TopBar),
      matching: find.byType(GestureDetector),
    );
    await tester.tap(gesture);
    await tester.pump(const Duration(milliseconds: 50));
    await tester.tap(gesture);
    await tester.pump();
    expect(window.log, contains('restore'));
    expect(find.byIcon(Icons.close), findsNothing);
    final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
    await mouse.addPointer(
      location: tester.getCenter(find.byType(MouseRegion).first),
    );
    await tester.pump();
    expect(find.byIcon(Icons.close), findsOneWidget);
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

  testWidgets('source page scans a valid repack', (tester) async {
    final dir = await Directory.systemTemp.createTemp('source-ui');
    final bed = await pumpBed(tester, const SourcePage());
    bed.scanner.scans[dir.path] = scanFor(dir.path);
    await tester.enterText(find.byType(TextField), dir.path);
    await tester.tap(find.text('Scan'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    expect(bed.installer.scan?.valid, isTrue);
    expect(find.text('Repack detected'), findsOneWidget);
    expect(find.text('Continue to destination'), findsOneWidget);
    await tester.tap(find.text('Continue to destination'));
    await tester.pump();
    expect(bed.nav.page, AppPage.destination);
    await dir.delete(recursive: true);
  });

  testWidgets('source page browse scans picked folder and shows failure', (
    tester,
  ) async {
    final bed = await pumpBed(tester, const SourcePage());
    await tester.tap(find.text('Browse…'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    expect(bed.installer.sourcePath, '/tmp/picked');
    expect(find.text('Could not scan this folder'), findsOneWidget);
  });

  testWidgets('destination page validates and continues', (tester) async {
    final repack = await Directory.systemTemp.createTemp('destination-source');
    final out = await Directory.systemTemp.createTemp('opengirl-out');
    final bed = await pumpBed(tester, const DestinationPage());
    bed.scanner.scans[repack.path] = scanFor(repack.path);
    await bed.installer.selectSource(repack.path);
    await tester.pump();
    await tester.enterText(find.byType(TextField), out.path);
    await tester.pump();
    await tester.tap(find.text('Continue to install'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 50));
    expect(bed.nav.page, AppPage.install);
    await repack.delete(recursive: true);
    await out.delete(recursive: true);
  });

  testWidgets('install page runs extraction and copies controls', (
    tester,
  ) async {
    final repack = await makeRepack(checksum: false);
    final out = await Directory.systemTemp.createTemp('opengirl-out');
    final runner = FakeRunner(
      lines: ['Checking fg-01.bin', '1 files Data/a.bin', 'Verifying files'],
    );
    final bed = await pumpBed(tester, const InstallPage(), runner: runner);
    bed.installer.destinationPath = out.path;
    bed.scanner.scans[repack.path] = scanFor(repack.path);
    await bed.installer.selectSource(repack.path);
    await tester.pump();
    expect(find.text('Install'), findsWidgets);
    await tester.tap(find.text('Install').last);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    expect(runner.cancelled, isFalse);
    expect(bed.installer.phase, InstallPhase.complete);
    expect(find.text('Installation complete'), findsWidgets);
    expect(bed.installer.logs, isNotEmpty);
    await tester.tap(find.text('Copy log'));
    await tester.pump();
    await tester.tap(find.text('Clear'));
    await tester.pump();
    expect(bed.installer.logs, isEmpty);
    await repack.delete(recursive: true);
    await out.delete(recursive: true);
  });

  testWidgets('settings page changes language and theme and checks updates', (
    tester,
  ) async {
    final bed = await pumpBed(tester, const SettingsPage());
    expect(find.text('Settings'), findsWidgets);
    await tester.tap(find.text('Check for updates'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    expect(bed.version.result, isNotNull);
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
}
