import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:opengirl/state/navigation_store.dart';
import 'package:opengirl/views/app_pages.dart';
import 'package:opengirl/views/shell/app_shell.dart';

import 'harness.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  Future<TestBed> pumpShell(
    WidgetTester tester,
    AppPage page, {
    Locale locale = const Locale('en', 'GB'),
    ThemeMode mode = ThemeMode.light,
  }) async {
    await loadTestFonts();
    final bed = await pumpBed(
      tester,
      AppShell(window: FakeWindow(), showTopBar: true),
      locale: locale,
      mode: mode,
    );
    bed.nav.goTo(page);
    await tester.pump();
    return bed;
  }

  testWidgets('main screens', (tester) async {
    await pumpShell(tester, AppPage.source);
    await tester.pumpAndSettle();
    await expectLater(
      find.byType(AppShell),
      matchesGoldenFile('goldens/app_shell.png'),
    );

    await pumpShell(tester, AppPage.destination);
    await tester.pumpAndSettle();
    await expectLater(
      find.byType(AppShell),
      matchesGoldenFile('goldens/browse.png'),
    );

    await pumpShell(tester, AppPage.install);
    await tester.pumpAndSettle();
    await expectLater(
      find.byType(AppShell),
      matchesGoldenFile('goldens/mod_detail.png'),
    );

    await pumpShell(tester, AppPage.settings, mode: ThemeMode.dark);
    await tester.pumpAndSettle();
    await expectLater(
      find.byType(AppShell),
      matchesGoldenFile('goldens/settings.png'),
    );
  });

  testWidgets('localized settings screens', (tester) async {
    for (final locale in [
      const Locale('zh', 'Hans'),
      const Locale('ru'),
      const Locale('ga'),
    ]) {
      await pumpShell(tester, AppPage.settings, locale: locale);
      await tester.pumpAndSettle();
      await expectLater(
        find.byType(AppShell),
        matchesGoldenFile('goldens/settings_${locale.languageCode}.png'),
      );
    }
  });
}
