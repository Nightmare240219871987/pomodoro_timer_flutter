import 'package:flutter/material.dart';
import 'package:pomodoro_timer_flutter/src/data/auth_repository.dart';
import 'package:pomodoro_timer_flutter/src/data/firebase_auth_repository.dart';
import 'package:pomodoro_timer_flutter/src/data/shared_prefs.dart';
import 'package:pomodoro_timer_flutter/src/theme/theme_provider.dart';
import 'package:provider/provider.dart';

// ignore: must_be_immutable
class Settings extends StatefulWidget {
  const Settings({super.key});

  @override
  State<Settings> createState() => _SettingsState();
}

class _SettingsState extends State<Settings> {
  bool _firstBuild = true;
  bool _switchState = false;

  @override
  Widget build(BuildContext context) {
    AuthRepository auth = context.read<FirebaseAuthRepository>();
    ThemeProvider themeProvider = context.read<ThemeProvider>();
    SharedPrefs prefs = context.read<SharedPrefs>();
    if (_firstBuild) {
      _switchState = prefs.readDarkMode();
      _firstBuild = false;
    }
    return Column(
      children: [
        ListTile(
          leading: Text("Darkmode"),
          trailing: Switch(
            value: _switchState,
            onChanged: (value) {
              _switchState = value;
              themeProvider.setThemeMode(value);
              prefs.writeDarkMode(value);
              setState(() {});
            },
          ),
        ),
        ListTile(
          leading: Text("Account"),
          trailing: TextButton(
            onPressed: () async {
              await auth.signOut();
            },
            child: Text("Ausloggen"),
          ),
        ),
      ],
    );
  }
}
