import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:pomodoro_timer_flutter/src/data/auth_repository.dart';
import 'package:pomodoro_timer_flutter/src/data/database_repository.dart';
import 'package:pomodoro_timer_flutter/src/features/pomodoro_timer/presentation/pomodoro.dart';
import 'package:pomodoro_timer_flutter/src/features/settings/presentation/settings.dart';
import 'package:pomodoro_timer_flutter/src/features/task/presentation/add_task.dart';
import 'package:pomodoro_timer_flutter/src/features/task/presentation/task_page.dart';

// ignore: must_be_immutable
class LandingPage extends StatefulWidget {
  AuthRepository auth;
  DatabaseRepository db;
  LandingPage({super.key, required this.auth, required this.db});

  @override
  State<LandingPage> createState() => _LandingPageState();
}

class _LandingPageState extends State<LandingPage> {
  final List<Widget> _pages = [];
  int _currentPage = 0;
  @override
  void initState() {
    widget.db.initialize();
    _pages.add(Pomodoro());
    _pages.add(TaskPage(db: widget.db));
    _pages.add(Settings());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Pomodoro Timer"),
        actions: [
          IconButton(
            onPressed: () async {
              await widget.auth.signOut();
            },
            icon: Icon(Icons.logout),
          ),
        ],
      ),
      body: _pages[_currentPage],
      bottomNavigationBar: CurvedNavigationBar(
        onTap: (value) => setState(() {
          _currentPage = value;
        }),
        items: [
          const Icon(Icons.home),
          const Icon(Icons.task),
          const Icon(Icons.settings),
        ],
      ),
      floatingActionButton: _currentPage == 1
          ? FloatingActionButton(
              onPressed: () async {
                dynamic result = "";
                if (context.mounted) {
                  result = await Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) {
                        return AddTask(db: widget.db, auth: widget.auth);
                      },
                    ),
                  );
                }
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(result ?? "Task Erstellung abgebrochen."),
                    ),
                  );
                }
              },
              child: Icon(Icons.add),
            )
          : null,
    );
  }
}
