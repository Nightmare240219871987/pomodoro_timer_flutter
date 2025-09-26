import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:pomodoro_timer_flutter/src/common/task.dart';
import 'package:pomodoro_timer_flutter/src/data/database_repository.dart';

class FirebaseDatabaseRepository implements DatabaseRepository {
  @override
  Future<List<Task>> readTasks() async {
    print("Hallo");
    List<Task> tasks = [];
    QuerySnapshot<Map<String, dynamic>> tasksResult = await FirebaseFirestore
        .instance
        .collection("Tasks")
        .get();
    List<QueryDocumentSnapshot<Map<String, dynamic>>> tasksList =
        tasksResult.docs;
    for (int i = 0; i < tasksList.length; i++) {
      tasks.add(
        Task(
          taskTitle: tasksList[i]["taskTitle"],
          taskTime: tasksList[i]["taskTime"],
          uid: tasksList[i]["ownerId"],
          taskId: tasksList[i].id,
        ),
      );
    }
    return tasks;
  }
}
