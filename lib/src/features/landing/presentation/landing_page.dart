import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:pomodoro_timer_flutter/src/features/pomodoro_timer/presentation/pomodoro.dart';
import 'package:pomodoro_timer_flutter/src/features/settings/presentation/settings.dart'
    as s;
import 'package:pomodoro_timer_flutter/src/features/task/presentation/add_task.dart';
import 'package:pomodoro_timer_flutter/src/features/task/presentation/task_page.dart';

class LandingPage extends StatefulWidget {
  const LandingPage({super.key});

  @override
  State<LandingPage> createState() => _LandingPageState();
}

class _LandingPageState extends State<LandingPage> {
  final List<Widget> _pages = [];
  final List<String> _titles = ["Pomodoro Timer", "Tasks", "Settings"];
  late String _title;
  int _currentPage = 1;

  @override
  void initState() {
    _title = _titles[1];
    _pages.add(Pomodoro());
    _pages.add(TaskPage());
    _pages.add(s.Settings());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_title, style: TextStyle(color: Colors.white)),
      ),
      body: IndexedStack(index: _currentPage, children: _pages),
      bottomNavigationBar: Builder(
        builder: (context) {
          return CurvedNavigationBar(
            backgroundColor: Theme.of(context).scaffoldBackgroundColor,
            buttonBackgroundColor: Theme.of(context).primaryColor,
            color: Theme.of(context).primaryColor,
            index: _currentPage,
            onTap: (value) => setState(() {
              _title = _titles[value];
              _currentPage = value;
            }),
            items: [
              Icon(Icons.home, color: Colors.white),
              Icon(Icons.task, color: Colors.white),
              Icon(Icons.settings, color: Colors.white),
            ],
          );
        },
      ),
      floatingActionButton: _currentPage == 1
          ? FloatingActionButton(
              backgroundColor: Theme.of(context).primaryColor,
              foregroundColor: Colors.white,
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
