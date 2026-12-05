import 'package:flutter/material.dart';

import '../l10n/l10n_ext.dart';

class LogView extends StatelessWidget {
  const LogView({super.key, required this.lines});

  final List<String> lines;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      decoration: BoxDecoration(
        color: scheme.brightness == Brightness.dark
            ? const Color(0xFF0B0B0E)
            : const Color(0xFF242028),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(
          color: scheme.outlineVariant.withValues(alpha: 0.25),
        ),
      ),
      child: lines.isEmpty
          ? Center(
              child: Text(
                context.l10n.installationLogEmpty,
                style: TextStyle(color: Colors.white.withValues(alpha: 0.55)),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: lines.length,
              itemBuilder: (context, index) => Text(
                lines[index],
                style: const TextStyle(
                  color: Color(0xFFD7D2CB),
                  fontFamily: 'monospace',
                  fontFamilyFallback: ['Courier'],
                  fontSize: 11.5,
                  height: 1.35,
                ),
              ),
            ),
    );
  }
}
