import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_theme_colors.dart';
import 'app_theme_mode.dart';

/// Builds Material 3 [ThemeData] for each Liquid Glass theme mode.
class AppTheme {
  const AppTheme._();

  static ThemeData build(AppThemeMode mode) {
    final colors = switch (mode) {
      AppThemeMode.dark => AppThemeColors.dark,
      AppThemeMode.light => AppThemeColors.light,
      AppThemeMode.blue => AppThemeColors.blue,
    };

    final brightness = colors.isDark ? Brightness.dark : Brightness.light;
    final baseTextTheme = GoogleFonts.interTextTheme(
      ThemeData(brightness: brightness).textTheme,
    );

    final textTheme = baseTextTheme.copyWith(
      displayLarge: baseTextTheme.displayLarge?.copyWith(
        fontSize: 40,
        fontWeight: FontWeight.w500,
        letterSpacing: -0.8,
        height: 1.12,
        color: colors.textPrimary,
      ),
      displayMedium: baseTextTheme.displayMedium?.copyWith(
        fontSize: 34,
        fontWeight: FontWeight.w500,
        letterSpacing: -0.6,
        height: 1.15,
        color: colors.textPrimary,
      ),
      headlineLarge: baseTextTheme.headlineLarge?.copyWith(
        fontSize: 30,
        fontWeight: FontWeight.w500,
        letterSpacing: -0.4,
        height: 1.18,
        color: colors.textPrimary,
      ),
      headlineMedium: baseTextTheme.headlineMedium?.copyWith(
        fontSize: 22,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.2,
        color: colors.textPrimary,
      ),
      titleLarge: baseTextTheme.titleLarge?.copyWith(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: colors.textPrimary,
      ),
      titleMedium: baseTextTheme.titleMedium?.copyWith(
        fontSize: 15,
        fontWeight: FontWeight.w600,
        color: colors.textPrimary,
      ),
      bodyLarge: baseTextTheme.bodyLarge?.copyWith(
        fontSize: 15,
        fontWeight: FontWeight.w400,
        height: 1.45,
        color: colors.textSecondary,
      ),
      bodyMedium: baseTextTheme.bodyMedium?.copyWith(
        fontSize: 13.5,
        fontWeight: FontWeight.w400,
        height: 1.4,
        color: colors.textSecondary,
      ),
      labelLarge: baseTextTheme.labelLarge?.copyWith(
        fontSize: 15,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.1,
        color: colors.textPrimary,
      ),
      labelSmall: baseTextTheme.labelSmall?.copyWith(
        fontSize: 11.5,
        fontWeight: FontWeight.w600,
        letterSpacing: 1.4,
        color: colors.textSecondary,
      ),
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      scaffoldBackgroundColor: colors.bgBottom,
      colorScheme: ColorScheme.fromSeed(
        seedColor: colors.accent,
        brightness: brightness,
        primary: colors.accent,
        onPrimary: colors.onPrimary,
        surface: colors.glassFillStrong,
        onSurface: colors.textPrimary,
      ),
      textTheme: textTheme,
      splashFactory: InkRipple.splashFactory,
      dividerColor: colors.dividerColor,
      extensions: [colors],
    );
  }
}
