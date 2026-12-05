import 'dart:convert';
import 'dart:io';

import '../models/repack.dart';
import '../utils/format_utils.dart';

class RepackScanner {
  const RepackScanner();

  Future<RepackScan> scan(String rootPath) async {
    final root = Directory(rootPath);
    if (!await root.exists()) {
      throw FileSystemException('folder does not exist', rootPath);
    }
    final entries = await root.list(followLinks: false).toList();
    final files = entries.whereType<File>().toList();
    String? setupPath;
    for (final file in files) {
      if (file.uri.pathSegments.last.toLowerCase() == 'setup.exe') {
        setupPath = file.path;
        break;
      }
    }
    final volumes = <ArchiveVolume>[];
    for (final file in files) {
      final name = file.uri.pathSegments.last;
      final lower = name.toLowerCase();
      final isBin = lower.startsWith('fg-') && lower.endsWith('.bin');
      final isDodi = lower.startsWith('data') && lower.endsWith('.doi');
      if (!isBin && !isDodi) continue;
      volumes.add(
        ArchiveVolume(
          name: name,
          path: file.path,
          size: await file.length(),
          optional: lower.startsWith('fg-selective-'),
        ),
      );
    }
    volumes.sort((a, b) => compareNaturalNames(a.name, b.name));
    final checksumFiles = <String>[];
    final listed = <String>{};
    final md5Dir = Directory('${root.path}${Platform.pathSeparator}MD5');
    if (await md5Dir.exists()) {
      final md5Entries = await md5Dir.list(followLinks: false).toList();
      for (final entity in md5Entries.whereType<File>()) {
        if (!entity.path.toLowerCase().endsWith('.md5')) continue;
        checksumFiles.add(entity.path);
        final text = await entity.readAsString();
        for (final line in const LineSplitter().convert(text)) {
          final match = RegExp(r'^[0-9a-fA-F]{32}\s+\*?(.+)$')
              .firstMatch(line.trim());
          if (match == null) continue;
          final normalized = match.group(1)!.replaceAll('\\', '/');
          final name = normalized.split('/').last;
          if (name.toLowerCase().endsWith('.bin') ||
              name.toLowerCase().endsWith('.doi')) {
            listed.add(name.toLowerCase());
          }
        }
      }
    }
    return RepackScan(
      rootPath: root.path,
      setupPath: setupPath,
      volumes: volumes,
      checksumFiles: checksumFiles,
      listedVolumeNames: listed,
    );
  }

  static bool plainAsciiPath(String path) =>
      path.codeUnits.every((unit) => unit < 128);
}
