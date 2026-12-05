import 'package:flutter/material.dart';

class AppTheme {
  static const accent = Color(0xFFD64B4B);
  static const accentDark = Color(0xFF8F2525);

  static ThemeData dark() {
    final scheme = ColorScheme.fromSeed(
      seedColor: accent,
      brightness: Brightness.dark,
      surface: const Color(0xFF151519),
    );
    return _base(scheme).copyWith(
      scaffoldBackgroundColor: const Color(0xFF101013),
      cardColor: const Color(0xFF1B1B21),
    );
  }

  static ThemeData light() {
    final scheme = ColorScheme.fromSeed(
      seedColor: accent,
      brightness: Brightness.light,
      surface: const Color(0xFFF5F1EC),
    );
    return _base(scheme).copyWith(
      scaffoldBackgroundColor: const Color(0xFFECE7E0),
      cardColor: const Color(0xFFFAF7F2),
    );
  }

  static ThemeData _base(ColorScheme scheme) => ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    fontFamily: 'Inter',
    visualDensity: VisualDensity.compact,
    splashFactory: NoSplash.splashFactory,
    listTileTheme: const ListTileThemeData(
      dense: true,
      contentPadding: EdgeInsets.symmetric(horizontal: 12),
      minLeadingWidth: 24,
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: scheme.surfaceContainerHighest.withValues(alpha: 0.35),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(6),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(6),
        borderSide: BorderSide(
          color: scheme.outlineVariant.withValues(alpha: 0.35),
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(6),
        borderSide: const BorderSide(color: accent),
      ),
      isDense: true,
    ),
    progressIndicatorTheme: const ProgressIndicatorThemeData(
      linearMinHeight: 5,
      color: accent,
    ),
  );
}
