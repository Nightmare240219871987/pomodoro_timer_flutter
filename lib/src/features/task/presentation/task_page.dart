import 'package:flutter/material.dart';
import 'package:pomodoro_timer_flutter/src/data/firestore_repository.dart';
import 'package:pomodoro_timer_flutter/src/features/task/presentation/edit_task.dart';
import 'package:provider/provider.dart';

class TaskPage extends StatefulWidget {
  const TaskPage({super.key});

  @override
  State<TaskPage> createState() => _TaskPageState();
}

class _TaskPageState extends State<TaskPage> {
  @override
  Widget build(BuildContext context) {
    final FirestoreRepository db = context.read<FirestoreRepository>();
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          Text("ToDo´s"),
          Consumer<FirestoreRepository>(
            builder: (context, value, child) {
              return Expanded(
                child: ListView.builder(
                  itemCount: db.taskList.length,
                  itemBuilder: (context, index) {
                    return Card(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: ListTile(
                          subtitleTextStyle: TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                          leading: SizedBox(
                            width: 90,
                            child: Text(db.taskList[index].title),
                          ),
                          subtitle: Text("${db.taskList[index].time} Min"),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: Icon(
                                  Icons.check,
                                  size: 14,
                                  color: db.taskList[index].isMarked
                                      ? Colors.red
                                      : Colors.black,
                                ),
                                onPressed: () {
                                  db.setTaskMarked(index, true);
                                  setState(() {});
                                },
                              ),
                              IconButton(
                                onPressed: () async {
                                  String result = await Navigator.of(context)
                                      .push(
                                        MaterialPageRoute(
                                          builder: (context) => EditTask(
                                            task: db.taskList[index],
                                          ),
                                        ),
                                      );
                                  if (context.mounted) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(content: Text(result)),
                                    );
                                  }
                                },
                                icon: Icon(Icons.edit),
                              ),
                              IconButton(
                                onPressed: () async {
                                  await db.deleteTask(db.taskList[index].id);
                                },
                                icon: Icon(Icons.delete, color: Colors.red),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
