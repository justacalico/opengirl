import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../l10n/l10n_ext.dart';
import '../models/app_update.dart';
import '../state/version_store.dart';

class UpdateCheckTile extends StatelessWidget {
  const UpdateCheckTile({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final store = context.watch<VersionStore>();
    final latest = store.latest;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ListTile(
          leading: const Icon(Icons.system_update_alt, size: 20),
          title: Text(l10n.checkForUpdates),
          subtitle: Text(l10n.currentVersion('${store.installed}')),
          trailing: store.checking
              ? const SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Icon(Icons.refresh, size: 18),
          onTap: store.checking ? null : store.check,
        ),
        if (store.result == UpdateCheckResult.upToDate)
          _ResultLine(icon: Icons.check_circle, text: l10n.upToDate)
        else if (store.result == UpdateCheckResult.failed)
          _ResultLine(
            icon: Icons.error_outline,
            text: l10n.updateCheckFailed,
            error: true,
          )
        else if (store.result == UpdateCheckResult.updateAvailable &&
            latest != null)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    l10n.updateAvailableBanner('${latest.version}'),
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ),
                TextButton(
                  onPressed: () => launchUrl(Uri.parse(latest.url)),
                  child: Text(l10n.viewRelease),
                ),
                TextButton(
                  onPressed: () => launchUrl(Uri.parse(store.releasesUrl)),
                  child: Text(l10n.viewAllReleases),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

class _ResultLine extends StatelessWidget {
  const _ResultLine({
    required this.icon,
    required this.text,
    this.error = false,
  });

  final IconData icon;
  final String text;
  final bool error;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Icon(icon, size: 16, color: error ? scheme.error : scheme.primary),
          const SizedBox(width: 8),
          Text(text, style: Theme.of(context).textTheme.bodySmall),
        ],
      ),
    );
  }
}
