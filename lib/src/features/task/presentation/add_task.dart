import 'package:flutter/material.dart';
import 'package:pomodoro_timer_flutter/src/common/task.dart';
import 'package:pomodoro_timer_flutter/src/data/auth_repository.dart';
import 'package:pomodoro_timer_flutter/src/data/database_repository.dart';

// ignore: must_be_immutable
class AddTask extends StatelessWidget {
  final TextEditingController _titleCtrl = TextEditingController();
  final TextEditingController _timeCtrl = TextEditingController();
  DatabaseRepository db;
  AuthRepository auth;
  AddTask({super.key, required this.auth, required this.db});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Task Hinzufügen")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          spacing: 8,
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.max,
          children: [
            Text(""),
            TextField(
              controller: _titleCtrl,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: "Titel",
                hintText: "Geben sie den Titel der Aufgabe ein.",
              ),
            ),
            TextField(
              controller: _timeCtrl,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: "Zeit in Minuten",
                hintText: "Geben sie die Zeit in Minuten ein.",
              ),
            ),
            ElevatedButton(
              onPressed: () async {
                Task t = Task(
                  isMarked: false,
                  id: "",
                  ownerId: await auth.getCurrentUserId(),
                  title: _titleCtrl.text,
                  time: int.parse(_timeCtrl.text),
                );
                await db.createTask(t);
                if (context.mounted) {
                  Navigator.of(context).pop("Task wurde erfolgreich erstellt.");
                }
              },
              child: Text("Hinzufügen"),
            ),
          ],
        ),
      ),
    );
  }
}
