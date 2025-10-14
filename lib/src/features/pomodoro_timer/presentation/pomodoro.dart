import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:pomodoro_timer_flutter/src/common/task.dart';
import 'package:pomodoro_timer_flutter/src/common/timer.dart';
import 'package:pomodoro_timer_flutter/src/data/database_repository.dart';
import 'package:pomodoro_timer_flutter/src/data/firestore_repository.dart';
import 'package:pomodoro_timer_flutter/src/features/pomodoro_timer/domain/utils.dart';
import 'package:provider/provider.dart';

class Pomodoro extends StatefulWidget {
  const Pomodoro({super.key});

  @override
  State<Pomodoro> createState() => _PomodoroState();
}

class _PomodoroState extends State<Pomodoro> {
  late FirestoreRepository _db;
  String _buttonText = "Timer starten";
  Timer? _timer;
  Stream<double>? _timerStream;
  final AudioPlayer _player = AudioPlayer();
  bool isPause = false;

  Future<void> playSound() async {
    await _player.setVolume(1);
    await _player.play(AssetSource("audio/bell.mp3"));
  }

  @override
  Widget build(BuildContext context) {
    _db = context.read<FirestoreRepository>();
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: SizedBox(
        width: double.infinity,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.max,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Consumer<FirestoreRepository>(
              builder: (context, value, child) {
                for (Task t in value.taskList) {
                  if (t.isMarked) {
                    return Text(
                      " Aufgabe : ${isPause ? "Pause" : t.title}",
                      style: TextStyle(
                        fontWeight: FontWeight.w300,
                        fontSize: 20,
                      ),
                      textAlign: TextAlign.center,
                    );
                  }
                }
                return Text(
                  "Aufgabe :",
                  style: TextStyle(fontWeight: FontWeight.w300, fontSize: 20),
                  textAlign: TextAlign.center,
                );
              },
            ),

            Consumer<FirestoreRepository>(
              builder: (context, value, child) {
                return StreamBuilder(
                  stream: _timerStream,
                  builder: (context, snapshot) {
                    late Task t;
                    t = value.getTaskMarked()!;
                    if (snapshot.hasData) {
                      return Text(
                        """${Utils.getMinutesFromDouble(snapshot.data!)} Min ${Utils.getSecondsFromDouble(snapshot.data!)} Sek""",
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      );
                    }
                    if (snapshot.hasError) return Text("${snapshot.error}");
                    return Text(
                      "${t.time} Min 0 Sek",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    );
                  },
                );
              },
            ),

            ElevatedButton(
              onPressed: () async {
                Task? task;
                if (context.mounted) {
                  for (int i = 0; i < _db.taskList.length; i++) {
                    if (_db.taskList[i].isMarked) {
                      task = _db.taskList[i];
                      break;
                    }
                  }
                }
                if (_timer == null) {
                  _timer = Timer(
                    time: task != null ? task.time : 0,
                    onFinished: () async {
                      _db = context.read<FirestoreRepository>();
                      await playSound();
                      if (!isPause) {
                        if (context.mounted) {
                          showDialog(
                            context: context,
                            builder: (context) {
                              return AlertDialog(
                                icon: Icon(Icons.info),
                                content: const Text(
                                  "Haben sie die Aufgabe beendet ? Wenn sie die Aufgabe nicht beendet heben dann bleibt der Task in den Todos. Wenn sie die aufgabe beendet haben wird der Task gelöscht. In beiden Fällen wir ein 5 Min Timer erstellt der für eine Pause.",
                                ),
                                actions: [
                                  TextButton(
                                    onPressed: () {
                                      _timer = Timer(
                                        time: 1,
                                        onFinished: onFinishedPause,
                                        onCancel: onCancelPause,
                                      );
                                      _timerStream = _timer!.startTimer();
                                      Navigator.of(context).pop();
                                      setState(() {
                                        isPause = true;
                                      });
                                    },
                                    child: const Text("nicht fertig"),
                                  ),
                                  TextButton(
                                    onPressed: null,
                                    child: const Text("fertig"),
                                  ),
                                ],
                              );
                            },
                          );
                        }
                      }
                    },
                    onCancel: () {},
                  );
                  _timerStream = _timer!.startTimer();
                  _buttonText = "Timer stoppen";
                } else {
                  _timer!.stopTimer();
                  _timer = null;
                  _buttonText = "Timer starten";
                }
                setState(() {});
              },
              child: Text(_buttonText),
            ),
          ],
        ),
      ),
    );
  }

  void onFinishedPause() {
    playSound();
    _timer = Timer(
      time: _db.getTaskMarked()!.time,
      onFinished: () {
        _timer!.stopTimer();
      },
      onCancel: null,
    );
    _timerStream = _timer!.startTimer();
    setState(() {
      isPause = false;
    });
  }

  void onCancelPause() {}
}
