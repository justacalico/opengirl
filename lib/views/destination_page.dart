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

class DestinationPage extends StatefulWidget {
  const DestinationPage({super.key});

  @override
  State<DestinationPage> createState() => _DestinationPageState();
}

class _DestinationPageState extends State<DestinationPage> {
  late final TextEditingController _controller;
  bool? _usable;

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
    if (_controller.text != installer.destinationPath &&
        installer.destinationPath.isNotEmpty) {
      _controller.text = installer.destinationPath;
    }
    final ascii = RepackScanner.plainAsciiPath(_controller.text);
    return PageScaffold(
      title: l10n.destinationTitle,
      subtitle: l10n.destinationSubtitle,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _controller,
                  decoration: InputDecoration(
                    labelText: l10n.destinationFolderLabel,
                    hintText: l10n.destinationHint,
                  ),
                  onChanged: (value) {
                    _usable = null;
                    context.read<InstallerStore>().selectDestination(
                      value.trim(),
                    );
                  },
                ),
              ),
              const SizedBox(width: 8),
              InstallerButton(
                label: l10n.browseForFolder,
                icon: Icons.folder_open,
                primary: false,
                onPressed: () => _browse(context),
              ),
            ],
          ),
          const SizedBox(height: 12),
          CheckboxListTile(
            value: installer.overwriteExisting,
            onChanged: (value) =>
                installer.setOverwriteExisting(value ?? false),
            title: Text(l10n.overwriteExisting),
            controlAffinity: ListTileControlAffinity.leading,
            contentPadding: EdgeInsets.zero,
          ),
          const SizedBox(height: 12),
          Expanded(
            child: Card(
              elevation: 0,
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.diagnostics,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 12),
                    _DiagnosticLine(
                      icon: Icons.compress,
                      text: installer.scan == null
                          ? l10n.selectValidFirst
                          : l10n.compressedSize(
                              formatBytes(installer.scan!.packedBytes),
                            ),
                    ),
                    _DiagnosticLine(
                      icon: Icons.space_dashboard_outlined,
                      text: installer.plan.unpackedBytes == 0
                          ? l10n.unknownSpace
                          : l10n.requiredSpace(
                              formatBytes(installer.plan.unpackedBytes),
                            ),
                    ),
                    _DiagnosticLine(
                      icon: ascii ? Icons.check_circle : Icons.error_outline,
                      text: ascii ? l10n.ok : l10n.pathEncodingWarning,
                      error: !ascii,
                    ),
                    if (_usable == false)
                      _DiagnosticLine(
                        icon: Icons.error_outline,
                        text: l10n.destinationNotEmpty,
                        error: true,
                      ),
                    const Spacer(),
                    Text(
                      l10n.destinationStepHint,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              InstallerButton(
                label: l10n.backToSource,
                icon: Icons.arrow_back,
                primary: false,
                onPressed: () =>
                    context.read<NavigationStore>().goTo(AppPage.source),
              ),
              const Spacer(),
              InstallerButton(
                label: l10n.continueToInstall,
                icon: Icons.arrow_forward,
                onPressed:
                    installer.scan?.valid == true &&
                        installer.destinationPath.isNotEmpty &&
                        ascii
                    ? () => _continue(context)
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
    await context.read<InstallerStore>().selectDestination(picked);
    if (!context.mounted) return;
    await context.read<SettingsStore>().setDestinationDir(picked);
    if (!mounted) return;
    setState(() => _usable = null);
  }

  Future<void> _continue(BuildContext context) async {
    final installer = context.read<InstallerStore>();
    final usable = await installer.destinationUsable();
    if (!context.mounted) return;
    setState(() => _usable = usable);
    if (!usable) return;
    await context.read<SettingsStore>().setDestinationDir(
      installer.destinationPath,
    );
    if (!context.mounted) return;
    context.read<NavigationStore>().goTo(AppPage.install);
  }
}

class _DiagnosticLine extends StatelessWidget {
  const _DiagnosticLine({
    required this.icon,
    required this.text,
    this.error = false,
  });

  final IconData icon;
  final String text;
  final bool error;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 10),
    child: Row(
      children: [
        Icon(
          icon,
          size: 17,
          color: error ? Theme.of(context).colorScheme.error : null,
        ),
        const SizedBox(width: 8),
        Expanded(child: Text(text)),
      ],
    ),
  );
}
