import 'package:flutter/material.dart';
import 'package:pomodoro_timer_flutter/src/data/database_repository.dart';

// ignore: must_be_immutable
class TaskPage extends StatelessWidget {
  DatabaseRepository db;
  TaskPage({super.key, required this.db});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: db.readTasks(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.max,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [CircularProgressIndicator()],
          );
        }
        if (snapshot.connectionState == ConnectionState.done &&
            snapshot.hasData) {
          return ListView.builder(
            itemCount: snapshot.data!.length,
            itemBuilder: (context, index) {
              return ListTile(
                leading: Text(snapshot.data![index].taskTitle),
                subtitle: Text("${snapshot.data![index].taskTime} Min"),
              );
            },
          );
        }
        if (snapshot.connectionState == ConnectionState.done &&
            snapshot.hasError) {
          Column(
            children: [
              Icon(Icons.error, color: Colors.red),
              Text("Error : ${snapshot.error}"),
            ],
          );
        }
        return Text("Es wurde keine Aktion durchgeührt.");
      },
    );
  }
}
