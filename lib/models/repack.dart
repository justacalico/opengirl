class ArchiveVolume {
  const ArchiveVolume({
    required this.name,
    required this.path,
    required this.size,
    required this.optional,
  });

  final String name;
  final String path;
  final int size;
  final bool optional;
}

class RepackScan {
  const RepackScan({
    required this.rootPath,
    required this.setupPath,
    required this.volumes,
    required this.checksumFiles,
    required this.listedVolumeNames,
  });

  final String rootPath;
  final String? setupPath;
  final List<ArchiveVolume> volumes;
  final List<String> checksumFiles;
  final Set<String> listedVolumeNames;

  bool get hasSetup => setupPath != null;
  bool get hasArchives => volumes.isNotEmpty;
  bool get valid => hasSetup && hasArchives && missingRequiredVolumes == 0;
  int get packedBytes => volumes.fold(0, (sum, volume) => sum + volume.size);

  int get missingRequiredVolumes => listedVolumeNames.where((name) {
    final lower = name.toLowerCase();
    if (lower.startsWith('fg-selective-')) return false;
    return !volumes.any((volume) => volume.name.toLowerCase() == lower);
  }).length;

  int get missingOptionalVolumes => listedVolumeNames.where((name) {
    final lower = name.toLowerCase();
    if (!lower.startsWith('fg-selective-')) return false;
    return !volumes.any((volume) => volume.name.toLowerCase() == lower);
  }).length;
}
