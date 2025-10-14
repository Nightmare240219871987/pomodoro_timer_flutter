import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:pomodoro_timer_flutter/src/common/task.dart';
import 'package:pomodoro_timer_flutter/src/data/database_repository.dart';

class FirestoreRepository extends ChangeNotifier implements DatabaseRepository {
  List<Task> taskList = [];
  bool isStreamisRunning = true;

  @override
  Future<void> createTask(Task t) async {
    await FirebaseFirestore.instance.collection("tasks").add(t.toMap());
    await getTasks();
    notifyListeners();
  }

  @override
  Future<void> deleteTask(String id) async {
    await FirebaseFirestore.instance.collection("tasks").doc(id).delete();
    await getTasks();
    notifyListeners();
  }

  @override
  Future<List<Task>> getTasks() async {
    List<Task> tasks = [];

    QuerySnapshot<Map<String, dynamic>> list = await FirebaseFirestore.instance
        .collection("tasks")
        .where("ownerId", isEqualTo: FirebaseAuth.instance.currentUser!.uid)
        .get();

    for (QueryDocumentSnapshot doc in list.docs) {
      tasks.add(
        Task(
          isMarked: false,
          title: doc["taskTitle"],
          time: doc["taskTime"],
          ownerId: doc["ownerId"],
          id: doc.id,
        ),
      );
    }
    try {
      tasks[0].isMarked = true;
    } catch (e) {
      null;
    }

    taskList = tasks;
    notifyListeners();
    return tasks;
  }

  @override
  Future<void> updateTask(String id, Task task) async {
    await FirebaseFirestore.instance.collection("tasks").doc(id).update({
      "taskTitle": task.title,
      "taskTime": task.time,
    });
    notifyListeners();
  }

  @override
  void initialize() {
    getTasks();
    notifyListeners();
  }

  @override
  void setTaskMarked(int index, bool marked) {
    for (int i = 0; i < taskList.length; i++) {
      if (i == index) {
        taskList[i].isMarked = true;
        continue;
      }
      taskList[i].isMarked = false;
    }
    notifyListeners();
  }

  @override
  Task? getTaskMarked() {
    Task? t;
    for (int i = 0; i < taskList.length; i++) {
      if (taskList[i].isMarked) {
        t = taskList[i];
      }
    }
    return t;
  }
}
