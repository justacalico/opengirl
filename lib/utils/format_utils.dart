String formatBytes(int bytes) {
  if (bytes < 1024) return '$bytes B';
  const units = ['KiB', 'MiB', 'GiB', 'TiB'];
  var value = bytes.toDouble();
  var unit = -1;
  do {
    value /= 1024;
    unit++;
  } while (value >= 1024 && unit < units.length - 1);
  return '${value >= 100
      ? value.toStringAsFixed(0)
      : value >= 10
      ? value.toStringAsFixed(1)
      : value.toStringAsFixed(2)} ${units[unit]}';
}

int compareNaturalNames(String a, String b) {
  final ar = RegExp(r'(\d+)')
      .allMatches(a.toLowerCase())
      .expand((m) => [m.group(0)!])
      .toList();
  final br = RegExp(r'(\d+)')
      .allMatches(b.toLowerCase())
      .expand((m) => [m.group(0)!])
      .toList();
  final an = a.toLowerCase().replaceAll(RegExp(r'\d+'), '');
  final bn = b.toLowerCase().replaceAll(RegExp(r'\d+'), '');
  final first = an.compareTo(bn);
  if (first != 0) return first;
  for (var i = 0; i < ar.length && i < br.length; i++) {
    final result = int.parse(ar[i]).compareTo(int.parse(br[i]));
    if (result != 0) return result;
  }
  return ar.length.compareTo(br.length);
}
