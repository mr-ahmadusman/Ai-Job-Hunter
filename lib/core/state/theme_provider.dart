import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../theme/app_theme_mode.dart';

const _kThemeModePrefKey = 'job_hunter_theme_mode';

/// Provides the active [AppThemeMode] (`dark`, `light`, `blue`)
/// with instant switching and persistence via `SharedPreferences`.
final themeModeProvider =
    StateNotifierProvider<ThemeModeNotifier, AppThemeMode>((ref) {
  return ThemeModeNotifier();
});

class ThemeModeNotifier extends StateNotifier<AppThemeMode> {
  ThemeModeNotifier() : super(AppThemeMode.dark) {
    _loadSavedTheme();
  }

  Future<void> _loadSavedTheme() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString(_kThemeModePrefKey);
    if (saved != null) {
      state = AppThemeMode.fromStorage(saved);
    }
  }

  Future<void> setTheme(AppThemeMode mode) async {
    if (state == mode) return;
    state = mode;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_kThemeModePrefKey, mode.storageKey);
  }

  Future<void> cycle() => setTheme(state.next);
}
