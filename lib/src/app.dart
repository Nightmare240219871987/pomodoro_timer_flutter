import 'package:flutter/material.dart';
import 'package:pomodoro_timer_flutter/src/data/auth_repository.dart';
import 'package:pomodoro_timer_flutter/src/data/firebase_auth_repository.dart';
import 'package:pomodoro_timer_flutter/src/data/shared_prefs.dart';
import 'package:pomodoro_timer_flutter/src/features/landing/presentation/landing_page.dart';
import 'package:pomodoro_timer_flutter/src/features/login_page/presentation/login_page.dart';
import 'package:provider/provider.dart';
import 'package:pomodoro_timer_flutter/src/theme/theme_provider.dart';

// ignore: must_be_immutable
class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      SharedPrefs prefs = context.read<SharedPrefs>();
      ThemeProvider themeProvider = context.read<ThemeProvider>();
      themeProvider.setThemeMode(prefs.readDarkMode());
    });
  }

  @override
  Widget build(BuildContext context) {
    AuthRepository auth = context.read<FirebaseAuthRepository>();
    return Consumer<ThemeProvider>(
      builder: (context, value, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: value.currentTheme,
          home: StreamBuilder(
            stream: auth.authStateChanged(),
            builder: (context, snapshot) {
              return snapshot.data == null ? LoginPage() : LandingPage();
            },
          ),
        );
      },
    );
  }
}
