import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../constants/app_constants.dart';

part 'theme_mode_provider.g.dart';

/// Overridden in `main.dart` with the initialized [SharedPreferences] instance.
@Riverpod(keepAlive: true)
SharedPreferences? sharedPreferences(Ref ref) => null;

/// Manages and persists the user's [ThemeMode] preference.
@Riverpod(keepAlive: true)
class ThemeModeController extends _$ThemeModeController {
  @override
  ThemeMode build() {
    final prefs = ref.watch(sharedPreferencesProvider);
    final stored = prefs?.getString(AppConstants.themeModeStorageKey);
    return switch (stored) {
      'light' => ThemeMode.light,
      'dark' => ThemeMode.dark,
      _ => ThemeMode.system,
    };
  }

  Future<void> toggleTheme(Brightness currentPlatformBrightness) async {
    final currentlyDark =
        state == ThemeMode.dark ||
        (state == ThemeMode.system &&
            currentPlatformBrightness == Brightness.dark);
    final nextMode = currentlyDark ? ThemeMode.light : ThemeMode.dark;
    await setThemeMode(nextMode);
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    state = mode;
    final prefs = ref.read(sharedPreferencesProvider);
    await prefs?.setString(AppConstants.themeModeStorageKey, mode.name);
  }
}
