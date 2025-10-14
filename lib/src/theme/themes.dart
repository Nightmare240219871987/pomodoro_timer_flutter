import 'package:flutter/material.dart';

ThemeData lightTheme = ThemeData(
  appBarTheme: AppBarTheme(backgroundColor: Colors.red.shade300),
  brightness: Brightness.light,
  listTileTheme: ListTileThemeData(
    textColor: Colors.black,
    subtitleTextStyle: TextStyle(fontWeight: FontWeight.bold),
  ),
  primaryColor: Colors.red.shade400,
);

ThemeData darkTheme = ThemeData(
  appBarTheme: AppBarTheme(backgroundColor: Colors.red.shade300),
  brightness: Brightness.dark,
  listTileTheme: ListTileThemeData(
    textColor: Colors.white,
    subtitleTextStyle: TextStyle(fontWeight: FontWeight.bold),
  ),
  primaryColor: Colors.red.shade400,
);
