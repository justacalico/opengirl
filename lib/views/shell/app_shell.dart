import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../services/window_controller.dart';
import '../../state/navigation_store.dart';
import '../app_pages.dart';
import '../destination_page.dart';
import '../install_page.dart';
import '../settings_page.dart';
import '../source_page.dart';
import 'side_bar.dart';
import 'top_bar.dart';

class AppShell extends StatelessWidget {
  const AppShell({super.key, required this.window, this.showTopBar});

  final WindowController window;
  final bool? showTopBar;

  static bool get isDesktop =>
      !kIsWeb && (Platform.isLinux || Platform.isWindows || Platform.isMacOS);

  @override
  Widget build(BuildContext context) {
    final nav = context.watch<NavigationStore>();
    final topBar = showTopBar ?? isDesktop;
    final wide = MediaQuery.sizeOf(context).width >= 760;
    return Scaffold(
      drawer: wide ? null : Drawer(child: _DrawerContent(nav: nav)),
      body: Column(
        children: [
          if (topBar) TopBar(window: window),
          Expanded(
            child: Row(
              children: [
                if (wide) SideBar(selected: nav.page, onSelect: nav.goTo),
                Expanded(child: _content(nav.page)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _content(AppPage page) => switch (page) {
    AppPage.source => const SourcePage(),
    AppPage.destination => const DestinationPage(),
    AppPage.install => const InstallPage(),
    AppPage.settings => const SettingsPage(),
  };
}

class _DrawerContent extends StatelessWidget {
  const _DrawerContent({required this.nav});

  final NavigationStore nav;

  @override
  Widget build(BuildContext context) => ListView(
    padding: EdgeInsets.zero,
    children: [
      for (final (page, icon, label) in SideBar.items(context))
        ListTile(
          leading: Icon(icon, size: 20),
          title: Text(label),
          selected: page == nav.page,
          onTap: () {
            nav.goTo(page);
            Scaffold.of(context).closeDrawer();
          },
        ),
    ],
  );
}
