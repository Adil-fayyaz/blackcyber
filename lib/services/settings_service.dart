import 'package:flutter/material.dart';
import 'package:shared_preferences.dart';

class SettingsService extends ChangeNotifier {
  static const String _languageKey = 'language';
  static const String _themeKey = 'theme';

  String _languageCode = 'en'; // Default: English
  bool _isDarkTheme = true; // Default: Dark

  String get languageCode => _languageCode;
  bool get isDarkTheme => _isDarkTheme;
  ThemeMode get themeMode => _isDarkTheme ? ThemeMode.dark : ThemeMode.light;

  SettingsService() {
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    _languageCode = prefs.getString(_languageKey) ?? 'en';
    _isDarkTheme = prefs.getBool(_themeKey) ?? true;
    notifyListeners();
  }

  Future<void> setLanguage(String code) async {
    _languageCode = code;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_languageKey, code);
    notifyListeners();
  }

  Future<void> setTheme(bool dark) async {
    _isDarkTheme = dark;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_themeKey, dark);
    notifyListeners();
  }

  Future<void> toggleTheme() async {
    await setTheme(!_isDarkTheme);
  }
}

