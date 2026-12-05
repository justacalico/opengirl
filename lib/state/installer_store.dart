import 'dart:io';

import 'package:flutter/foundation.dart';

import '../models/extraction.dart';
import '../models/repack.dart';
import '../services/extractor_runner.dart';
import '../services/repack_scanner.dart';

typedef DestinationProbe = Future<bool> Function(String path, bool overwrite);

Future<bool> ioDestinationProbe(String path, bool overwrite) async {
  if (path.isEmpty) return false;
  final dir = Directory(path);
  if (!await dir.exists()) return true;
  if (!overwrite) {
    final empty = await dir.list(followLinks: false).isEmpty;
    if (!empty) return false;
  }
  try {
    final probe = File(
      '${dir.path}${Platform.pathSeparator}.opengirl-write-test',
    );
    await probe.writeAsBytes(const []);
    await probe.delete();
    return true;
  } catch (_) {
    return false;
  }
}

class InstallerStore extends ChangeNotifier {
  InstallerStore({
    RepackScanner? scanner,
    this.runner,
    DestinationProbe? destinationProbe,
  }) : scanner = scanner ?? const RepackScanner(),
       destinationProbe = destinationProbe ?? ioDestinationProbe;

  final RepackScanner scanner;
  final ExtractorRunner? runner;
  final DestinationProbe destinationProbe;

  RepackScan? scan;
  String sourcePath = '';
  String destinationPath = '';
  bool scanning = false;
  Object? scanError;
  bool overwriteExisting = false;
  ExtractionPlan plan = ExtractionPlan.empty;
  InstallPhase phase = InstallPhase.ready;
  final List<String> logs = [];
  int filesDone = 0;
  String currentFile = '';
  bool _cancelRequested = false;

  bool get running => switch (phase) {
    InstallPhase.preparing ||
    InstallPhase.listing ||
    InstallPhase.checking ||
    InstallPhase.extracting ||
    InstallPhase.verifying => true,
    _ => false,
  };

  bool get canInstall =>
      scan?.valid == true &&
      destinationPath.isNotEmpty &&
      RepackScanner.plainAsciiPath(sourcePath) &&
      RepackScanner.plainAsciiPath(destinationPath) &&
      runner != null;

  double? get progress {
    if (plan.totalFiles == 0 || filesDone == 0) return null;
    return (filesDone / plan.totalFiles).clamp(0.0, 1.0);
  }

  Future<void> selectSource(String path) async {
    sourcePath = path;
    scanning = true;
    scanError = null;
    scan = null;
    notifyListeners();
    try {
      scan = await scanner.scan(path);
    } catch (error) {
      scanError = error;
    } finally {
      scanning = false;
      notifyListeners();
    }
  }

  Future<void> selectDestination(String path) async {
    destinationPath = path;
    notifyListeners();
  }

  void setOverwriteExisting(bool value) {
    overwriteExisting = value;
    notifyListeners();
  }

  Future<bool> destinationUsable() =>
      destinationProbe(destinationPath, overwriteExisting);

  void clearLogs() {
    logs.clear();
    notifyListeners();
  }

  Future<void> cancel() async {
    _cancelRequested = true;
    await runner?.cancel();
  }

  Future<void> start() async {
    final activeRunner = runner;
    if (!canInstall || activeRunner == null || running) return;
    _cancelRequested = false;
    phase = InstallPhase.preparing;
    plan = ExtractionPlan.empty;
    filesDone = 0;
    currentFile = '';
    logs.clear();
    notifyListeners();
    var exitCode = 1;
    try {
      phase = InstallPhase.listing;
      notifyListeners();
      plan = await activeRunner.analyze(sourcePath);
      phase = InstallPhase.checking;
      notifyListeners();
      await for (final line in activeRunner.extract(
        sourcePath,
        destinationPath,
      )) {
        if (line.isExit) {
          exitCode = line.exitCode!;
          continue;
        }
        _consume(line.text);
      }
      if (_cancelRequested) {
        phase = InstallPhase.cancelled;
      } else {
        phase = exitCode == 0 ? InstallPhase.complete : InstallPhase.failed;
      }
    } catch (error) {
      logs.add('$error');
      phase = _cancelRequested ? InstallPhase.cancelled : InstallPhase.failed;
    }
    notifyListeners();
  }

  void _consume(String text) {
    final trimmed = text.trimRight();
    if (trimmed.trim().isNotEmpty) logs.add(trimmed);
    if (logs.length > 1200) logs.removeRange(0, logs.length - 1200);
    final lower = trimmed.toLowerCase();
    if (lower.contains('checking ')) {
      phase = InstallPhase.checking;
    } else if (lower.contains('verifying files') ||
        lower.contains('verifying ')) {
      phase = InstallPhase.verifying;
    } else if (lower.contains('extracting ') || lower.contains('unpacking ')) {
      phase = InstallPhase.extracting;
    }
    final progressMatch = RegExp(r'^\s*(\d+) files\s+(.+)$')
        .firstMatch(trimmed);
    if (progressMatch != null) {
      filesDone = int.parse(progressMatch.group(1)!);
      currentFile = progressMatch.group(2)!.trim();
      phase = InstallPhase.extracting;
    }
    notifyListeners();
  }
}
