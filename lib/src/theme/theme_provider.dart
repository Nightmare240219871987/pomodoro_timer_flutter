import 'package:flutter/material.dart';
import 'package:pomodoro_timer_flutter/src/theme/themes.dart';

class ThemeProvider extends ChangeNotifier {
  ThemeData currentTheme = lightTheme;

  void setThemeMode(bool darkMode) {
    if (darkMode) {
      currentTheme = darkTheme;
    } else {
      currentTheme = lightTheme;
    }
    notifyListeners();
  }
}
