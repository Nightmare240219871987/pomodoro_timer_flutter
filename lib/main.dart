import 'package:flutter/material.dart';
import 'package:pomodoro_timer_flutter/src/app.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:pomodoro_timer_flutter/firebase_options.dart';
import 'package:pomodoro_timer_flutter/src/data/auth_repository.dart';
import 'package:pomodoro_timer_flutter/src/data/database_repository.dart';
import 'package:pomodoro_timer_flutter/src/data/firebase_auth_repository.dart';
import 'package:pomodoro_timer_flutter/src/data/firestore_repository.dart';
import 'package:pomodoro_timer_flutter/src/data/shared_prefs.dart';
import 'package:pomodoro_timer_flutter/src/theme/theme_provider.dart';
import 'package:provider/provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  final DatabaseRepository db = FirestoreRepository();
  final AuthRepository auth = FirebaseAuthRepository();
  final SharedPrefs prefs = SharedPrefs();
  await prefs.initialize();
  if (await auth.getCurrentUserId() != null) {
    await db.getTasks();
  }

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => auth as FirebaseAuthRepository),
        ChangeNotifierProvider(create: (_) => (db as FirestoreRepository)),
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => prefs),
      ],
      child: App(),
    ),
  );
}
