import 'package:flutter/material.dart';
import 'package:pomodoro_timer_flutter/src/data/auth_repository.dart';
import 'package:pomodoro_timer_flutter/src/features/landing/presentation/landing_page.dart';
import 'package:pomodoro_timer_flutter/src/features/login_page/presentation/login_page.dart';

// ignore: must_be_immutable
class App extends StatelessWidget {
  AuthRepository auth;
  App({super.key, required this.auth});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      showPerformanceOverlay: false,
      debugShowCheckedModeBanner: false,
      home: StreamBuilder(
        stream: auth.authStateChanged(),
        builder: (context, snapshot) {
          return snapshot.data == null
              ? LoginPage(auth: auth)
              : LandingPage(auth: auth);
        },
      ),
    );
  }
}
