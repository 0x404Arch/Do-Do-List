import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeProvider extends ChangeNotifier {
  bool _toggleDarkMode = false;

  ThemeProvider() {
    // loads saved theme when provider starts
    loadTheme();
  }

  bool get toggleDarkMode => _toggleDarkMode;

  void toggleMode() async {
    _toggleDarkMode = !_toggleDarkMode; // reverses value

    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool('darkMode', _toggleDarkMode);

    notifyListeners();
  }

  Future<void> loadTheme() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    _toggleDarkMode = prefs.getBool('darkMode') ?? false;

    notifyListeners();
  }
}
