import 'dart:async';
import 'dart:convert';
import 'dart:io';

import '../models/extraction.dart';
import 'engine_bundle.dart';
import 'external_process.dart';
import 'wine_locator.dart';

abstract class ExtractorRunner {
  Future<ExtractionPlan> analyze(String packDir);
  Stream<ExtractorLine> extract(String packDir, String destinationDir);
  Future<void> cancel();
}

class ProcessExtractorRunner implements ExtractorRunner {
  ProcessExtractorRunner({
    required this.engine,
    WineLocator? wineLocator,
    ExternalProcessFactory? processFactory,
    bool? isWindows,
  }) : wineLocator = wineLocator ?? const WineLocator(),
       processFactory = processFactory ?? defaultExternalProcessFactory,
       isWindows = isWindows ?? Platform.isWindows;

  final EngineBundle engine;
  final WineLocator wineLocator;
  final ExternalProcessFactory processFactory;
  final bool isWindows;
  ExternalProcess? _active;

  Future<List<String>> _command() async {
    final extractor = await engine.prepare();
    if (isWindows) return [extractor.path];
    final wine = wineLocator.executable();
    if (wine == null || wine.isEmpty) {
      throw StateError('wine is required on this platform');
    }
    return [wine, extractor.path];
  }

  Map<String, String> _environment() {
    final env = Map<String, String>.from(Platform.environment);
    env['WINEDEBUG'] = '-all';
    env.remove('NoDefaultCurrentDirectoryInExePath');
    return env;
  }

  @override
  Future<ExtractionPlan> analyze(String packDir) async {
    final command = await _command();
    final process = await processFactory(command.first, [
      ...command.sublist(1),
      packDir,
      '--list',
      '--skip-bin-check',
    ], environment: _environment());
    var files = 0;
    var unpacked = 0;
    var packed = 0;
    var exitCode = 0;
    await for (final line in _lines(process)) {
      if (line.isExit) {
        exitCode = line.exitCode!;
        continue;
      }
      final match = RegExp(
        r'^\s*(\d+) files, (\d+) MB unpacked, (\d+) MB packed\s*$',
      ).firstMatch(line.text);
      if (match == null) continue;
      files += int.parse(match.group(1)!);
      unpacked += int.parse(match.group(2)!) * 1024 * 1024;
      packed += int.parse(match.group(3)!) * 1024 * 1024;
    }
    if (exitCode != 0) throw StateError('extractor list failed: $exitCode');
    return ExtractionPlan(
      totalFiles: files,
      unpackedBytes: unpacked,
      packedBytes: packed,
    );
  }

  @override
  Stream<ExtractorLine> extract(String packDir, String destinationDir) async* {
    final command = await _command();
    final process = await processFactory(command.first, [
      ...command.sublist(1),
      packDir,
      '-d',
      destinationDir,
    ], environment: _environment());
    _active = process;
    try {
      await for (final line in _lines(process)) {
        yield line;
      }
    } finally {
      _active = null;
    }
  }

  @override
  Future<void> cancel() async {
    _active?.kill();
  }

  Stream<ExtractorLine> _lines(ExternalProcess process) async* {
    final controller = StreamController<ExtractorLine>();
    var open = 2;
    void closeOne() {
      open--;
      if (open == 0) controller.close();
    }

    _decodeLines(process.stdout).listen(
      (line) => controller.add(ExtractorLine(line)),
      onError: controller.addError,
      onDone: closeOne,
    );
    _decodeLines(process.stderr).listen(
      (line) => controller.add(ExtractorLine(line, error: true)),
      onError: controller.addError,
      onDone: closeOne,
    );
    await for (final line in controller.stream) {
      yield line;
    }
    yield ExtractorLine('', exitCode: await process.exitCode);
  }

  Stream<String> _decodeLines(Stream<List<int>> input) async* {
    final buffer = StringBuffer();
    await for (final chunk in input.transform(utf8.decoder)) {
      buffer.write(chunk);
      var text = buffer.toString();
      var end = 0;
      for (var i = 0; i < text.length; i++) {
        if (text[i] != '\n' && text[i] != '\r') continue;
        final line = text.substring(end, i);
        if (line.trim().isNotEmpty) yield line;
        if (text[i] == '\r' && i + 1 < text.length && text[i + 1] == '\n') i++;
        end = i + 1;
      }
      final rest = text.substring(end);
      buffer.clear();
      buffer.write(rest);
    }
    final tail = buffer.toString();
    if (tail.trim().isNotEmpty) yield tail;
  }
}
