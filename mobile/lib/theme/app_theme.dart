import 'package:flutter/material.dart';

/// Renkler tek yerde. Değerler site/index.html (açık ve koyu tema) ile aynıdır.
abstract final class AppColors {
  // Açık tema
  static const lightBg = Color(0xFFF2F1EC);
  static const lightCard = Color(0xFFFFFFFF);
  static const lightInk = Color(0xFF161D18);
  static const lightSoft = Color(0xFF56625A);
  static const lightLine = Color(0xFFDEDBD2);
  static const lightAccent = Color(0xFF0F7A47);
  static const lightOnAccent = Color(0xFFFFFFFF);
  static const lightLose = Color(0xFFB03A2E);

  // Koyu tema
  static const darkBg = Color(0xFF0C100E);
  static const darkCard = Color(0xFF141A17);
  static const darkInk = Color(0xFFE5ECE7);
  static const darkSoft = Color(0xFF94A399);
  static const darkLine = Color(0xFF25302A);
  static const darkAccent = Color(0xFF3EC27F);
  static const darkOnAccent = Color(0xFF0A120D);
  static const darkLose = Color(0xFFEF8376);

  // Google giriş düğmesi: Google marka kuralları gereği tema bağımsız sabit renkler.
  static const googleButtonBg = Color(0xFFFFFFFF);
  static const googleButtonInk = Color(0xFF1F1F1F);
  static const googleButtonLine = Color(0xFF747775);
}

/// Açık ve koyu tema. Renkler yalnız [AppColors] üzerinden gelir.
abstract final class AppTheme {
  static ThemeData light() => _build(
        brightness: Brightness.light,
        bg: AppColors.lightBg,
        card: AppColors.lightCard,
        ink: AppColors.lightInk,
        soft: AppColors.lightSoft,
        line: AppColors.lightLine,
        accent: AppColors.lightAccent,
        onAccent: AppColors.lightOnAccent,
        lose: AppColors.lightLose,
      );

  static ThemeData dark() => _build(
        brightness: Brightness.dark,
        bg: AppColors.darkBg,
        card: AppColors.darkCard,
        ink: AppColors.darkInk,
        soft: AppColors.darkSoft,
        line: AppColors.darkLine,
        accent: AppColors.darkAccent,
        onAccent: AppColors.darkOnAccent,
        lose: AppColors.darkLose,
      );

  static ThemeData _build({
    required Brightness brightness,
    required Color bg,
    required Color card,
    required Color ink,
    required Color soft,
    required Color line,
    required Color accent,
    required Color onAccent,
    required Color lose,
  }) {
    final scheme = ColorScheme.fromSeed(
      seedColor: accent,
      brightness: brightness,
      primary: accent,
      onPrimary: onAccent,
      surface: card,
      onSurface: ink,
      onSurfaceVariant: soft,
      outline: line,
      error: lose,
    );
    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
      scaffoldBackgroundColor: bg,
      appBarTheme: AppBarTheme(
        backgroundColor: bg,
        foregroundColor: ink,
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
      ),
      cardTheme: CardThemeData(
        color: card,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: BorderSide(color: line),
        ),
      ),
    );
  }
}
