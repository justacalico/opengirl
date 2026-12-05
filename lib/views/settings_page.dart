import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../l10n/l10n_ext.dart';
import '../services/engine_bundle.dart';
import '../state/settings_store.dart';
import '../widgets/language_selector.dart';
import '../widgets/page_scaffold.dart';
import '../widgets/update_check_tile.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return PageScaffold(
      title: l10n.settingsTitle,
      subtitle: l10n.aboutBody,
      child: ListView(
        children: [
          Card(
            elevation: 0,
            child: Column(
              children: [
                LanguageSelector(),
                ListTile(
                  leading: const Icon(Icons.dark_mode_outlined, size: 20),
                  title: Text(l10n.appearance),
                  trailing: DropdownButton<ThemeMode>(
                    value: context.watch<SettingsStore>().themeMode,
                    underline: const SizedBox(),
                    items: [
                      DropdownMenuItem(
                        value: ThemeMode.system,
                        child: Text(l10n.themeSystem),
                      ),
                      DropdownMenuItem(
                        value: ThemeMode.light,
                        child: Text(l10n.themeLight),
                      ),
                      DropdownMenuItem(
                        value: ThemeMode.dark,
                        child: Text(l10n.themeDark),
                      ),
                    ],
                    onChanged: (mode) {
                      if (mode != null) {
                        context.read<SettingsStore>().setThemeMode(mode);
                      }
                    },
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Card(
            elevation: 0,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 14, 16, 4),
                  child: Text(
                    l10n.engineSection,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
                ListTile(
                  leading: const Icon(
                    Icons.precision_manufacturing_outlined,
                    size: 20,
                  ),
                  title: Text(l10n.bundledEngine(EngineBundle.version)),
                  subtitle: Text(l10n.extractionEngineCredit),
                ),
                ListTile(
                  leading: Icon(
                    defaultTargetPlatform == TargetPlatform.windows
                        ? Icons.check_circle
                        : Icons.wine_bar,
                    size: 20,
                  ),
                  title: Text(
                    defaultTargetPlatform == TargetPlatform.windows
                        ? l10n.wineNotNeeded
                        : l10n.wineReady('wine'),
                  ),
                  subtitle: Text(
                    defaultTargetPlatform == TargetPlatform.windows
                        ? l10n.desktopOnly
                        : l10n.wineMissing,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Card(
            elevation: 0,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 14, 16, 4),
                  child: Text(
                    l10n.updatesSection,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
                const UpdateCheckTile(),
                const SizedBox(height: 8),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Card(
            elevation: 0,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.about,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  Text(l10n.aboutBody),
                  const SizedBox(height: 8),
                  Text(
                    l10n.fixedSizeWindow,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
