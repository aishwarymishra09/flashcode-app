import 'package:flutter/material.dart';

import '../storage/secure_storage.dart';

class ThemeProvider extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.light;

  ThemeMode get themeMode => _themeMode;

  bool get isDark => _themeMode == ThemeMode.dark;

  Future<void> loadTheme() async {
    final darkMode = await SecureStorage.isDarkMode();

    _themeMode = darkMode
        ? ThemeMode.dark
        : ThemeMode.light;

    notifyListeners();
  }

  Future<void> toggleTheme(bool isDark) async {
  _themeMode =
      isDark ? ThemeMode.dark : ThemeMode.light;

  notifyListeners();

  await SecureStorage.saveDarkMode(isDark);
}
}