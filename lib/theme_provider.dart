import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeProvider extends ChangeNotifier {
  bool _isCurrentlyDarkMode = false;
  static const String _userThemePreferenceKey = 'isDarkMode';

  bool get isCurrentlyDarkMode => _isCurrentlyDarkMode;

  ThemeProvider() {
    loadUserThemePreference();
  }

  // Load the user's saved theme preference
  Future<void> loadUserThemePreference() async {
    final userPreferences = await SharedPreferences.getInstance();
    _isCurrentlyDarkMode = userPreferences.getBool(_userThemePreferenceKey) ?? false;
    notifyListeners();
  }

  // Switch between light and dark themes
  Future<void> switchTheme() async {
    _isCurrentlyDarkMode = !_isCurrentlyDarkMode;
    final userPreferences = await SharedPreferences.getInstance();
    await userPreferences.setBool(_userThemePreferenceKey, _isCurrentlyDarkMode);
    notifyListeners();
  }

  // Get the appropriate theme for current mode
  ThemeData get currentTheme {
    return _isCurrentlyDarkMode ? _nightTheme : _dayTheme;
  }

  static final ThemeData _dayTheme = ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.blue,
      brightness: Brightness.light,
    ),
    useMaterial3: true,
  );

  static final ThemeData _nightTheme = ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.blue,
      brightness: Brightness.dark,
    ),
    useMaterial3: true,
  );

  // Backward compatibility properties
  bool get isDarkMode => isCurrentlyDarkMode;
  ThemeData get themeData => currentTheme;
  Future<void> toggleTheme() => switchTheme();
}