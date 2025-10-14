import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:pomodoro_timer_flutter/src/data/auth_repository.dart';
import 'package:pomodoro_timer_flutter/src/data/firebase_auth_repository.dart';
import 'package:pomodoro_timer_flutter/src/features/pomodoro_timer/presentation/pomodoro.dart';
import 'package:pomodoro_timer_flutter/src/features/settings/presentation/settings.dart'
    as s;
import 'package:pomodoro_timer_flutter/src/features/task/presentation/add_task.dart';
import 'package:pomodoro_timer_flutter/src/features/task/presentation/task_page.dart';
import 'package:provider/provider.dart';

class LandingPage extends StatefulWidget {
  const LandingPage({super.key});

  @override
  State<LandingPage> createState() => _LandingPageState();
}

class _LandingPageState extends State<LandingPage> {
  final List<Widget> _pages = [];
  int _currentPage = 1;
  @override
  void initState() {
    _pages.add(Pomodoro());
    _pages.add(TaskPage());
    _pages.add(s.Settings());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final AuthRepository auth = context.read<FirebaseAuthRepository>();
    return Scaffold(
      appBar: AppBar(
        title: const Text("Pomodoro Timer"),
        actions: [
          IconButton(
            onPressed: () async {
              await auth.signOut();
            },
            icon: Icon(Icons.logout),
          ),
        ],
      ),
      body: IndexedStack(index: _currentPage, children: _pages),
      bottomNavigationBar: CurvedNavigationBar(
        index: _currentPage,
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
                        return AddTask();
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
