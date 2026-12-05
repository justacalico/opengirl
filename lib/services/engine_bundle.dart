import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:flutter/services.dart';

typedef AssetBytesLoader = Future<ByteData> Function(String key);

class EngineBundle {
  EngineBundle({AssetBytesLoader? assetLoader, Directory? tempRoot})
    : assetLoader = assetLoader ?? rootBundle.load,
      tempRoot = tempRoot ?? Directory.systemTemp;

  static const assetKey = 'assets/engine/fitgirl-extractor.exe';
  static const version = '0.2.1';
  static const sha256Hash =
      'd4dbe676ee1b9eb23b9dc416ec69654da717c59aa89cb125557b11af59d98054';

  final AssetBytesLoader assetLoader;
  final Directory tempRoot;
  File? _prepared;

  Future<File> prepare() async {
    final existing = _prepared;
    if (existing != null && await existing.exists()) return existing;
    final data = await assetLoader(assetKey);
    final bytes = data.buffer.asUint8List(
      data.offsetInBytes,
      data.lengthInBytes,
    );
    final digest = sha256.convert(bytes).toString();
    if (digest != sha256Hash) {
      throw StateError('bundled extractor checksum mismatch');
    }
    final dir = await tempRoot.createTemp('opengirl-engine');
    final file = File(
      '${dir.path}${Platform.pathSeparator}fitgirl-extractor.exe',
    );
    await file.writeAsBytes(bytes, flush: true);
    _prepared = file;
    return file;
  }
}
