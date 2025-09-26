import 'package:pomodoro_timer_flutter/src/common/task.dart';

abstract class DatabaseRepository {
  Future<List<Task>> readTasks();
}
