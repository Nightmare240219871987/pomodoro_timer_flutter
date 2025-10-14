import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:pomodoro_timer_flutter/src/common/task.dart';
import 'package:pomodoro_timer_flutter/src/common/timer.dart';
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
  Timer? _timer;
  Stream<double>? _timerStream;
  final AudioPlayer _player = AudioPlayer();
  bool isPause = false;
  bool isRunningTimer = false;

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
                  key: ValueKey(_timerStream),
                  stream: _timerStream,
                  builder: (context, snapshot) {
                    Task? t;
                    if (value.taskList.isNotEmpty) {
                      t = value.getTaskMarked()!;
                    }

                    t ??= Task(
                      id: "",
                      title: "",
                      time: 0,
                      isMarked: true,
                      ownerId: "",
                    );

                    if (snapshot.hasData) {
                      return Text(
                        "${Utils.getMinutesFromDouble(isRunningTimer ? snapshot.data! : t.time.toDouble())} Min ${Utils.getSecondsFromDouble(isRunningTimer ? snapshot.data! : 0)} Sek",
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
              onPressed: isPause
                  ? null
                  : () async {
                      if (isRunningTimer && _timer != null) {
                        await _timer!.stopTimer();
                        _timer = null;
                        isRunningTimer = false;
                        setState(() {});
                        return;
                      }
                      Task? task;
                      if (context.mounted) {
                        for (int i = 0; i < _db.taskList.length; i++) {
                          if (_db.taskList[i].isMarked) {
                            task = _db.taskList[i];
                            break;
                          }
                        }
                      }
                      if (!isRunningTimer) {
                        _timer = Timer(
                          time: task != null ? task.time : 0,
                          onFinished: () {
                            _db = context.read<FirestoreRepository>();
                            playSound();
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
                                              time: 5,
                                              onFinished: onFinishedPause,
                                              onCancel: null,
                                            );
                                            _timerStream = _timer!.startTimer();
                                            isRunningTimer = true;
                                            isPause = true;
                                            Navigator.of(context).pop();
                                            setState(() {});
                                          },
                                          child: const Text("nicht fertig"),
                                        ),
                                        TextButton(
                                          onPressed: () {
                                            _timer = Timer(
                                              time: 5,
                                              onFinished: onFinishedPause,
                                              onCancel: null,
                                            );
                                            _timerStream = _timer!.startTimer();
                                            isRunningTimer = true;
                                            isPause = true;
                                            _db.deleteTask(
                                              _db.getTaskMarked()!.id,
                                            );
                                            _db.setTaskMarked(0, true);
                                            task = _db.getTaskMarked();
                                            Navigator.of(context).pop();
                                            setState(() {});
                                          },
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
                        isRunningTimer = true;
                      } else {
                        await _timer!.stopTimer();
                        _timer = null;
                        isRunningTimer = false;
                      }
                      setState(() {});
                    },
              child: Text(isRunningTimer ? "Timer stoppen" : "Timer starten"),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> onFinishedPause() async {
    await playSound();
    await _timer!.stopTimer();
    _timer = null;
    _timerStream = null;
    isPause = false;
    isRunningTimer = false;
    _timer = Timer(
      time: _db.getTaskMarked()!.time,
      onFinished: null,
      onCancel: null,
    );
    setState(() {});
  }
}
