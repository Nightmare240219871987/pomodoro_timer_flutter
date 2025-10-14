import 'package:flutter/material.dart';
import 'package:pomodoro_timer_flutter/src/common/task.dart';
import 'package:pomodoro_timer_flutter/src/data/database_repository.dart';
import 'package:pomodoro_timer_flutter/src/data/firestore_repository.dart';
import 'package:provider/provider.dart';

// ignore: must_be_immutable
class EditTask extends StatefulWidget {
  late Task task;
  EditTask({super.key, required this.task});

  @override
  State<EditTask> createState() => _EditTaskState();
}

class _EditTaskState extends State<EditTask> {
  final TextEditingController _titleCtrl = TextEditingController();
  final TextEditingController _timeCtrl = TextEditingController();

  @override
  void initState() {
    _titleCtrl.text = widget.task.title;
    _timeCtrl.text = widget.task.time.toString();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final DatabaseRepository db = context.read<FirestoreRepository>();
    return Scaffold(
      appBar: AppBar(title: Text("Task editieren")),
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
                widget.task.title = _titleCtrl.text;
                widget.task.time = int.parse(_timeCtrl.text);
                await db.updateTask(widget.task.id, widget.task);
                if (context.mounted) {
                  Navigator.of(context).pop("Task wurde erfolgreich editiert.");
                }
              },
              child: Text("Editieren"),
            ),
          ],
        ),
      ),
    );
  }
}
