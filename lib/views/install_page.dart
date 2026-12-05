import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../l10n/l10n_ext.dart';
import '../models/extraction.dart';
import '../state/installer_store.dart';
import '../utils/format_utils.dart';
import '../widgets/installer_button.dart';
import '../widgets/log_view.dart';
import '../widgets/page_scaffold.dart';

class InstallPage extends StatelessWidget {
  const InstallPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final installer = context.watch<InstallerStore>();
    final status = _statusText(l10n, installer.phase);
    return PageScaffold(
      title: installer.phase == InstallPhase.ready ? l10n.installTitle : status,
      subtitle: l10n.installSubtitle,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Card(
            elevation: 0,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          installer.currentFile.isEmpty
                              ? (installer.plan.totalFiles == 0
                                    ? l10n.progressUnknown
                                    : l10n.progressFiles(
                                        installer.filesDone,
                                        installer.plan.totalFiles,
                                      ))
                              : l10n.currentFile(installer.currentFile),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        status,
                        style: Theme.of(context).textTheme.labelLarge,
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  LinearProgressIndicator(
                    value: installer.running
                        ? installer.progress
                        : installer.phase == InstallPhase.complete
                        ? 1
                        : 0,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    installer.plan.unpackedBytes == 0
                        ? l10n.installStepHint
                        : l10n.analysisReady(
                            installer.plan.totalFiles,
                            formatBytes(installer.plan.unpackedBytes),
                          ),
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Expanded(child: LogView(lines: installer.logs)),
          const SizedBox(height: 12),
          Row(
            children: [
              InstallerButton(
                label: l10n.copyLogs,
                icon: Icons.copy,
                primary: false,
                onPressed: installer.logs.isEmpty
                    ? null
                    : () => Clipboard.setData(
                        ClipboardData(text: installer.logs.join('\n')),
                      ),
              ),
              const SizedBox(width: 8),
              InstallerButton(
                label: l10n.clearLogs,
                icon: Icons.clear,
                primary: false,
                onPressed: installer.logs.isEmpty || installer.running
                    ? null
                    : installer.clearLogs,
              ),
              const Spacer(),
              if (installer.phase == InstallPhase.complete)
                InstallerButton(
                  label: l10n.openDestination,
                  icon: Icons.folder_open,
                  primary: false,
                  onPressed: () =>
                      launchUrl(Uri.file(installer.destinationPath)),
                )
              else if (installer.running)
                InstallerButton(
                  label: l10n.cancelInstallation,
                  icon: Icons.close,
                  primary: false,
                  onPressed: installer.cancel,
                ),
              const SizedBox(width: 8),
              InstallerButton(
                label:
                    installer.phase == InstallPhase.failed ||
                        installer.phase == InstallPhase.cancelled
                    ? l10n.restartInstallation
                    : l10n.startInstallation,
                icon: Icons.play_arrow,
                onPressed: installer.canInstall && !installer.running
                    ? installer.start
                    : null,
              ),
            ],
          ),
        ],
      ),
    );
  }

  String _statusText(dynamic l10n, InstallPhase phase) => switch (phase) {
    InstallPhase.ready => l10n.statusReady,
    InstallPhase.preparing => l10n.statusPreparing,
    InstallPhase.listing => l10n.statusListing,
    InstallPhase.checking => l10n.statusChecking,
    InstallPhase.extracting => l10n.statusExtracting,
    InstallPhase.verifying => l10n.statusVerifying,
    InstallPhase.complete => l10n.installCompleteTitle,
    InstallPhase.failed => l10n.installFailedTitle,
    InstallPhase.cancelled => l10n.installCancelledTitle,
  };
}
