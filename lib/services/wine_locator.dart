import 'dart:io';

class WineLocator {
  const WineLocator({this.environment, this.isWindows});

  final Map<String, String>? environment;
  final bool? isWindows;

  String? executable() {
    final windows = isWindows ?? Platform.isWindows;
    if (windows) return null;
    final env = environment ?? Platform.environment;
    final configured = env['OPENGIRL_WINE'] ?? env['WINE'];
    return configured == null || configured.isEmpty ? 'wine' : configured;
  }
}
