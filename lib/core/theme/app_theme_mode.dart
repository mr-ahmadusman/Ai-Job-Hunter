import 'package:flutter/material.dart';

/// The three supported Liquid Glass visual themes for Job Hunter v2.1.0.
enum AppThemeMode {
  /// Default — Deep Violet / Cosmic Indigo Glass.
  dark,

  /// Airy Soft Lavender Glass.
  light,

  /// Deep Ocean Navy / Royal Blue Glass.
  blue;

  /// Human-readable label for menus and tooltips.
  String get label => switch (this) {
        AppThemeMode.dark => 'Dark Glass',
        AppThemeMode.light => 'Light Glass',
        AppThemeMode.blue => 'Blue Glass',
      };

  /// Storage key used in SharedPreferences.
  String get storageKey => name;

  /// Whether this theme uses light foreground ink (dark/blue) or dark ink (light).
  bool get isDark => this != AppThemeMode.light;

  /// Next theme in the top-bar cycle: Dark -> Light -> Blue -> Dark.
  AppThemeMode get next => switch (this) {
        AppThemeMode.dark => AppThemeMode.light,
        AppThemeMode.light => AppThemeMode.blue,
        AppThemeMode.blue => AppThemeMode.dark,
      };

  /// Icon shown in the top app bar theme toggle button.
  IconData get icon => switch (this) {
        AppThemeMode.dark => Icons.dark_mode_outlined,
        AppThemeMode.light => Icons.wb_sunny_outlined,
        AppThemeMode.blue => Icons.water_drop_outlined,
      };

  /// Parse a persisted string safely, falling back to [dark].
  static AppThemeMode fromStorage(String? value) {
    return AppThemeMode.values.firstWhere(
      (mode) => mode.storageKey == value,
      orElse: () => AppThemeMode.dark,
    );
  }
}
