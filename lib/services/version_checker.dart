import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/app_update.dart';
import '../utils/version_utils.dart';

class VersionChecker {
  const VersionChecker(
    this._http, {
    this.projectPath = 'HttpAnimations/opengirl',
  });

  final http.Client _http;
  final String projectPath;

  String get releasesUrl => 'https://gitlab.com/$projectPath/-/releases';

  Future<AppUpdate?> latestRelease() async {
    var page = 1;
    AppUpdate? best;
    while (true) {
      final response = await _http.get(
        Uri.parse(
          'https://gitlab.com/api/v4/projects/${Uri.encodeComponent(projectPath)}'
          '/releases?per_page=100&page=$page&order_by=released_at&sort=desc',
        ),
      );
      if (response.statusCode != 200) {
        throw Exception('releases api: ${response.statusCode}');
      }
      final list = jsonDecode(response.body) as List;
      if (list.isEmpty) break;
      for (final item in list) {
        final tag = (item as Map<String, dynamic>)['tag_name'] as String? ?? '';
        final version = Version.tryParse(tag);
        if (version != null && (best == null || version > best.version)) {
          best = AppUpdate(
            tag: tag,
            version: version,
            url: 'https://gitlab.com/$projectPath/-/releases/$tag',
          );
        }
      }
      if (list.length < 100) break;
      page++;
    }
    return best;
  }
}
