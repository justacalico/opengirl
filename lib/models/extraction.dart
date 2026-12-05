class ExtractionPlan {
  const ExtractionPlan({
    required this.totalFiles,
    required this.unpackedBytes,
    required this.packedBytes,
  });

  final int totalFiles;
  final int unpackedBytes;
  final int packedBytes;

  static const empty = ExtractionPlan(
    totalFiles: 0,
    unpackedBytes: 0,
    packedBytes: 0,
  );
}

class ExtractorLine {
  const ExtractorLine(this.text, {this.error = false, this.exitCode});

  final String text;
  final bool error;
  final int? exitCode;

  bool get isExit => exitCode != null;
}

enum InstallPhase {
  ready,
  preparing,
  listing,
  checking,
  extracting,
  verifying,
  complete,
  failed,
  cancelled,
}
