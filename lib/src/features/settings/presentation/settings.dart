import 'package:flutter/material.dart';
import 'package:pomodoro_timer_flutter/src/data/auth_repository.dart';
import 'package:pomodoro_timer_flutter/src/data/firebase_auth_repository.dart';
import 'package:provider/provider.dart';

class Settings extends StatelessWidget {
  const Settings({super.key});

  @override
  Widget build(BuildContext context) {
    AuthRepository auth = context.read<FirebaseAuthRepository>();
    return Column(
      children: [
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
