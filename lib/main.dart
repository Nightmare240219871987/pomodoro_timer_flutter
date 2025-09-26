import 'package:flutter/material.dart';
import 'package:pomodoro_timer_flutter/src/app.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:pomodoro_timer_flutter/firebase_options.dart';
import 'package:pomodoro_timer_flutter/src/data/auth_repository.dart';
import 'package:pomodoro_timer_flutter/src/data/database_repository.dart';
import 'package:pomodoro_timer_flutter/src/data/firebase_auth_repository.dart';
import 'package:pomodoro_timer_flutter/src/data/firebase_database_repository.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  AuthRepository auth = FirebaseAuthRepository();
  DatabaseRepository db = FirebaseDatabaseRepository();
  runApp(App(auth: auth, db: db));
}
