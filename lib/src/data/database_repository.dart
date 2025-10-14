import 'package:pomodoro_timer_flutter/src/common/task.dart';

abstract class DatabaseRepository {
  Future<List<Task>> getTasks();
  void setTaskMarked(int index, bool marked);
  Task? getTaskMarked();
  void initialize();

  Future<void> deleteTask(String id);
  Future<void> updateTask();
  Future<void> createTask(Task t);
  Future<void> readTask();
}
