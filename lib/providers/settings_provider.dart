import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsProvider extends ChangeNotifier {
  final SharedPreferences sharedPreferences;
  static const String themeKey = 'theme_mode';
  static const String langKey = 'language_code';

  SettingsProvider({required this.sharedPreferences}) {
    _loadSettings();
  }

  ThemeMode _themeMode = ThemeMode.system;
  ThemeMode get themeMode => _themeMode;

  Locale _locale = const Locale('id');
  Locale get locale => _locale;

  void _loadSettings() {
    final themeIndex = sharedPreferences.getInt(themeKey);
    if (themeIndex != null) {
      _themeMode = ThemeMode.values[themeIndex];
    }

    final langCode = sharedPreferences.getString(langKey);
    if (langCode != null) {
      _locale = Locale(langCode);
    }
    notifyListeners();
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    _themeMode = mode;
    await sharedPreferences.setInt(themeKey, mode.index);
    notifyListeners();
  }

  Future<void> setLocale(Locale locale) async {
    _locale = locale;
    await sharedPreferences.setString(langKey, locale.languageCode);
    notifyListeners();
  }

  void toggleTheme(Brightness platformBrightness) {
    // Determine the current effective mode
    final bool isDark =
        _themeMode == ThemeMode.dark ||
        (_themeMode == ThemeMode.system &&
            platformBrightness == Brightness.dark);

    if (isDark) {
      setThemeMode(ThemeMode.light);
    } else {
      setThemeMode(ThemeMode.dark);
    }
  }
}
