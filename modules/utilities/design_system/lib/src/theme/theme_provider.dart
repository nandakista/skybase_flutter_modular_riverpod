import 'package:commons/commons.dart';
import 'package:flutter/material.dart';
import 'package:third_parties/data.dart';
import 'package:third_parties/riverpod.dart';

/// Storage key for theme mode preference
const String _storageThemeModeKey = 'theme_mode';

/// Theme mode notifier class
class ThemeModeNotifier extends Notifier<ThemeMode> {
  @override
  ThemeMode build() {
    // Load saved theme preference asynchronously
    _loadThemePreference();
    return ThemeMode.system; // Default while loading
  }

  /// Load theme preference from storage.
  Future<void> _loadThemePreference() async {
    try {
      const secureStorage = FlutterSecureStorage();
      final savedValue = await secureStorage.read(key: _storageThemeModeKey);

      final themeMode = _parseThemeMode(savedValue);
      state = themeMode;
    } catch (e, stackTrace) {
      AppLogger.error('Failed to load theme preference', e, stackTrace);
      state = ThemeMode.system; // Default to system
    }
  }

  ThemeMode _parseThemeMode(String? savedValue) {
    if (savedValue == null) {
      return ThemeMode.system; // Default to system theme
    }

    // Parse saved value
    switch (savedValue.toLowerCase()) {
      case 'light':
        return ThemeMode.light;
      case 'dark':
        return ThemeMode.dark;
      case 'system':
      default:
        return ThemeMode.system;
    }
  }

  /// Save theme preference to storage.
  Future<void> _saveThemePreference(ThemeMode themeMode) async {
    try {
      const secureStorage = FlutterSecureStorage();
      final value = switch (themeMode) {
        ThemeMode.light => 'light',
        ThemeMode.dark => 'dark',
        ThemeMode.system => 'system',
      };

      await secureStorage.write(key: _storageThemeModeKey, value: value);
      AppLogger.debug('Theme preference saved: $value');
    } catch (e, stackTrace) {
      AppLogger.error('Failed to save theme preference', e, stackTrace);
    }
  }

  /// Set theme mode.
  ///
  /// Updates the theme mode and saves the preference.
  Future<void> setThemeMode(ThemeMode themeMode) async {
    state = themeMode;
    await _saveThemePreference(themeMode);
  }

  /// Toggle between light and dark theme.
  ///
  /// If current mode is system, switches to light.
  /// If current mode is light, switches to dark.
  /// If current mode is dark, switches to light.
  Future<void> toggleTheme() async {
    final newMode = switch (state) {
      ThemeMode.light => ThemeMode.dark,
      ThemeMode.dark => ThemeMode.light,
      ThemeMode.system => ThemeMode.light,
    };

    await setThemeMode(newMode);
  }
}

/// Theme mode notifier provider
final themeModeNotifierProvider =
    NotifierProvider<ThemeModeNotifier, ThemeMode>(ThemeModeNotifier.new);

/// Provider for current theme mode (synchronous access).
///
/// This provides synchronous access to the current theme mode.
/// Use this when you need the theme mode synchronously.
final currentThemeModeProvider = Provider<ThemeMode>((ref) {
  return ref.watch(themeModeNotifierProvider);
});
