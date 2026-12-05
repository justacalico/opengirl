import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../l10n/l10n_ext.dart';
import '../opengirl_app.dart';
import '../services/repack_scanner.dart';
import '../state/installer_store.dart';
import '../state/navigation_store.dart';
import '../state/settings_store.dart';
import '../utils/format_utils.dart';
import '../widgets/installer_button.dart';
import '../widgets/page_scaffold.dart';
import 'app_pages.dart';

class SourcePage extends StatefulWidget {
  const SourcePage({super.key});

  @override
  State<SourcePage> createState() => _SourcePageState();
}

class _SourcePageState extends State<SourcePage> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final installer = context.watch<InstallerStore>();
    if (_controller.text != installer.sourcePath &&
        installer.sourcePath.isNotEmpty) {
      _controller.text = installer.sourcePath;
    }
    final scan = installer.scan;
    return PageScaffold(
      title: l10n.sourceTitle,
      subtitle: l10n.sourceSubtitle,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _controller,
                  decoration: InputDecoration(
                    labelText: l10n.repackFolderLabel,
                    hintText: l10n.repackFolderHint,
                  ),
                  onSubmitted: installer.scanning
                      ? null
                      : (_) => _scan(context),
                ),
              ),
              const SizedBox(width: 8),
              InstallerButton(
                label: l10n.browseForFolder,
                icon: Icons.folder_open,
                primary: false,
                onPressed: installer.scanning ? null : () => _browse(context),
              ),
              const SizedBox(width: 8),
              InstallerButton(
                label: scan == null ? l10n.scan : l10n.rescan,
                icon: Icons.search,
                onPressed: installer.scanning ? null : () => _scan(context),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Expanded(
            child: Card(
              elevation: 0,
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: installer.scanning
                    ? Center(child: Text(l10n.scanning))
                    : scan == null
                    ? _EmptyScanMessage(error: installer.scanError)
                    : _ScanDetails(scan: scan),
              ),
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              if (scan != null && !RepackScanner.plainAsciiPath(scan.rootPath))
                Expanded(
                  child: Text(
                    l10n.pathEncodingWarning,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.error,
                    ),
                  ),
                )
              else
                Expanded(
                  child: Text(
                    l10n.sourceStepHint,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ),
              InstallerButton(
                label: l10n.continueToDestination,
                icon: Icons.arrow_forward,
                onPressed: scan?.valid == true
                    ? () => context.read<NavigationStore>().goTo(
                        AppPage.destination,
                      )
                    : null,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Future<void> _browse(BuildContext context) async {
    final picked = await context.read<FolderPicker>()();
    if (picked == null || !context.mounted) return;
    _controller.text = picked;
    await _scan(context);
  }

  Future<void> _scan(BuildContext context) async {
    final path = _controller.text.trim();
    if (path.isEmpty) return;
    await context.read<InstallerStore>().selectSource(path);
    if (!context.mounted) return;
    await context.read<SettingsStore>().setSourceDir(path);
  }
}

class _EmptyScanMessage extends StatelessWidget {
  const _EmptyScanMessage({this.error});

  final Object? error;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.inventory_2_outlined,
            size: 42,
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
          const SizedBox(height: 12),
          Text(error == null ? l10n.invalidRepack : l10n.scanFailed),
          if (error != null) ...[
            const SizedBox(height: 6),
            Text(
              '$error',
              style: Theme.of(context).textTheme.bodySmall,
              textAlign: TextAlign.center,
            ),
          ],
        ],
      ),
    );
  }
}

class _ScanDetails extends StatelessWidget {
  const _ScanDetails({required this.scan});

  final dynamic scan;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(
              scan.valid ? Icons.check_circle : Icons.error_outline,
              color: scan.valid
                  ? Colors.green
                  : Theme.of(context).colorScheme.error,
            ),
            const SizedBox(width: 8),
            Text(
              scan.valid ? l10n.validRepack : l10n.invalidRepack,
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ],
        ),
        const SizedBox(height: 14),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            _Fact(
              icon: Icons.install_desktop,
              text: scan.hasSetup ? l10n.setupFound : l10n.setupMissing,
            ),
            _Fact(
              icon: Icons.inventory_2,
              text: l10n.archivesFound(scan.volumes.length),
            ),
            _Fact(
              icon: Icons.verified_outlined,
              text: l10n.checksumsFound(scan.checksumFiles.length),
            ),
            _Fact(
              icon: Icons.compress,
              text: l10n.compressedSize(formatBytes(scan.packedBytes)),
            ),
          ],
        ),
        if (scan.missingRequiredVolumes > 0 ||
            scan.missingOptionalVolumes > 0) ...[
          const SizedBox(height: 12),
          Text(
            scan.missingRequiredVolumes > 0
                ? l10n.missingVolumes(scan.missingRequiredVolumes)
                : l10n.optionalVolumesMissing(scan.missingOptionalVolumes),
            style: TextStyle(color: Theme.of(context).colorScheme.error),
          ),
        ],
        const SizedBox(height: 14),
        Text(l10n.volumeList, style: Theme.of(context).textTheme.labelLarge),
        const SizedBox(height: 6),
        Expanded(
          child: ListView.builder(
            itemCount: scan.volumes.length,
            itemBuilder: (context, index) {
              final volume = scan.volumes[index];
              return ListTile(
                dense: true,
                leading: const Icon(Icons.archive_outlined, size: 18),
                title: Text(volume.name),
                trailing: Text(formatBytes(volume.size)),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _Fact extends StatelessWidget {
  const _Fact({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
    decoration: BoxDecoration(
      color: Theme.of(context).colorScheme.surfaceContainerHighest
          .withValues(alpha: 0.4),
      borderRadius: BorderRadius.circular(20),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 15),
        const SizedBox(width: 6),
        Text(text, style: Theme.of(context).textTheme.bodySmall),
      ],
    ),
  );
}
