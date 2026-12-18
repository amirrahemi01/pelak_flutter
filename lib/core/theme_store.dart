import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Remembers the chosen theme between launches. Storage can fail (for
/// example in a private browser window); the app then just uses the system
/// theme.
class ThemeStore {
  ThemeStore(this._prefs);

  static const _key = 'theme_mode';

  final SharedPreferences? _prefs;

  static Future<ThemeStore> open() async {
    try {
      return ThemeStore(await SharedPreferences.getInstance());
    } catch (_) {
      return ThemeStore(null);
    }
  }

  ThemeMode load() => switch (_prefs?.getString(_key)) {
    'light' => ThemeMode.light,
    'dark' => ThemeMode.dark,
    _ => ThemeMode.system,
  };

  Future<void> save(ThemeMode mode) async {
    try {
      await _prefs?.setString(_key, mode.name);
    } catch (_) {}
  }
}
