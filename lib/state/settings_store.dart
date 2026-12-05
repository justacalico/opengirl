import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsStore extends ChangeNotifier {
  SettingsStore(this._prefs);

  static const _localeKey = 'app.locale';
  static const _themeKey = 'app.theme';
  static const _sourceKey = 'installer.source';
  static const _destinationKey = 'installer.destination';

  final SharedPreferences _prefs;
  Locale? _locale;
  ThemeMode _themeMode = ThemeMode.system;
  String? _sourceDir;
  String? _destinationDir;

  static const supportedLocales = [
    Locale('en', 'GB'),
    Locale('zh', 'Hans'),
    Locale('ru'),
    Locale('ga'),
  ];

  Locale? get locale => _locale;
  ThemeMode get themeMode => _themeMode;
  String? get sourceDir => _sourceDir;
  String? get destinationDir => _destinationDir;

  void restore() {
    final code = _prefs.getString(_localeKey);
    _locale = code == null || code.isEmpty ? null : _parseLocale(code);
    _themeMode = switch (_prefs.getString(_themeKey)) {
      'light' => ThemeMode.light,
      'dark' => ThemeMode.dark,
      _ => ThemeMode.system,
    };
    _sourceDir = _prefs.getString(_sourceKey);
    _destinationDir = _prefs.getString(_destinationKey);
    notifyListeners();
  }

  Locale? _parseLocale(String code) {
    final parts = code.split('_');
    return Locale(parts[0], parts.length > 1 ? parts[1] : null);
  }

  Future<void> setLocale(Locale? locale) async {
    _locale = locale;
    if (locale == null) {
      await _prefs.remove(_localeKey);
    } else {
      final code = locale.countryCode == null
          ? locale.languageCode
          : '${locale.languageCode}_${locale.countryCode}';
      await _prefs.setString(_localeKey, code);
    }
    notifyListeners();
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    _themeMode = mode;
    await _prefs.setString(_themeKey, switch (mode) {
      ThemeMode.system => 'system',
      ThemeMode.light => 'light',
      ThemeMode.dark => 'dark',
    });
    notifyListeners();
  }

  Future<void> setSourceDir(String? dir) async {
    _sourceDir = dir;
    if (dir == null) {
      await _prefs.remove(_sourceKey);
    } else {
      await _prefs.setString(_sourceKey, dir);
    }
    notifyListeners();
  }

  Future<void> setDestinationDir(String? dir) async {
    _destinationDir = dir;
    if (dir == null) {
      await _prefs.remove(_destinationKey);
    } else {
      await _prefs.setString(_destinationKey, dir);
    }
    notifyListeners();
  }
}
