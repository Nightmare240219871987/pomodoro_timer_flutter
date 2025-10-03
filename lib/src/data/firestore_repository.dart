import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:pomodoro_timer_flutter/src/common/task.dart';
import 'package:pomodoro_timer_flutter/src/data/database_repository.dart';

class FirestoreRepository extends ChangeNotifier implements DatabaseRepository {
  ValueNotifier<List<Task>> taskList = ValueNotifier([]);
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
    taskList.value = tasks;
    notifyListeners();
    return tasks;
  }

  @override
  Future<void> readTask() {
    // TODO: implement readTask
    throw UnimplementedError();
  }

  @override
  Future<void> updateTask() {
    // TODO: implement updateTask
    throw UnimplementedError();
  }

  @override
  void initialize() {
    getTasks();
  }

  @override
  void setTaskMarked(String id) {
    for (int i = 0; i < taskList.value.length; i++) {
      if (taskList.value[i].id == id) {
        taskList.value[i].isMarked = true;
      } else {
        taskList.value[i].isMarked = false;
      }
    }
  }
}
