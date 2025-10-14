import 'package:flutter/material.dart';
import 'package:pomodoro_timer_flutter/src/data/shared_pref_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefs extends ChangeNotifier implements SharedPrefRepository {
  late final SharedPreferences prefs;
  @override
  Future<void> initialize() async {
    prefs = await SharedPreferences.getInstance();
  }

  @override
  bool readDarkMode() {
    if (prefs.getBool("isDarkmode") == null) {
      prefs.setBool("isDarkmode", false);
    }
    return prefs.getBool("isDarkmode")!;
  }

  @override
  void writeDarkMode(bool value) {
    prefs.setBool("isDarkmode", value);
    notifyListeners();
  }
}
