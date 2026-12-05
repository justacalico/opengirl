import 'package:flutter/material.dart';

import '../../l10n/l10n_ext.dart';
import '../app_pages.dart';

class SideBar extends StatelessWidget {
  const SideBar({super.key, required this.selected, required this.onSelect});

  final AppPage selected;
  final ValueChanged<AppPage> onSelect;
  static const width = 228.0;

  static List<(AppPage, IconData, String)> items(BuildContext context) {
    final l10n = context.l10n;
    return [
      (AppPage.source, Icons.folder_open, l10n.navSource),
      (AppPage.destination, Icons.save_alt, l10n.navDestination),
      (AppPage.install, Icons.install_desktop, l10n.navInstall),
      (AppPage.settings, Icons.settings_outlined, l10n.navSettings),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      width: width,
      decoration: BoxDecoration(
        color: scheme.surfaceContainerLow.withValues(alpha: 0.65),
        border: Border(
          right: BorderSide(
            color: scheme.outlineVariant.withValues(alpha: 0.25),
          ),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (final (page, icon, label) in items(context))
              SideBarRow(
                icon: icon,
                label: label,
                selected: page == selected,
                onTap: () => onSelect(page),
              ),
            const Spacer(),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Text(
                context.l10n.fixedSizeWindow,
                style: Theme.of(context).textTheme.bodySmall
                    ?.copyWith(color: scheme.onSurfaceVariant, fontSize: 10.5),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class SideBarRow extends StatelessWidget {
  const SideBarRow({
    super.key,
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 3),
      child: Material(
        color: Colors.transparent,
        shape: const StadiumBorder(),
        child: ListTile(
          dense: true,
          leading: Icon(icon, size: 20),
          title: Text(label),
          selected: selected,
          selectedTileColor: scheme.secondaryContainer,
          selectedColor: scheme.onSecondaryContainer,
          hoverColor: scheme.surfaceContainerHighest,
          shape: const StadiumBorder(),
          onTap: onTap,
        ),
      ),
    );
  }
}
