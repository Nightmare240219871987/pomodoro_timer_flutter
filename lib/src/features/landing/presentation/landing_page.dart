import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:pomodoro_timer_flutter/src/features/pomodoro_timer/presentation/pomodoro.dart';
import 'package:pomodoro_timer_flutter/src/features/settings/presentation/settings.dart';
import 'package:pomodoro_timer_flutter/src/features/task/presentation/task_page.dart';

class LandingPage extends StatefulWidget {
  const LandingPage({super.key});

  @override
  State<LandingPage> createState() => _LandingPageState();
}

class _LandingPageState extends State<LandingPage> {
  final List<Widget> _pages = [];
  int _currentPage = 0;
  @override
  void initState() {
    _pages.add(Pomodoro());
    _pages.add(TaskPage());
    _pages.add(Settings());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Pomodoro Timer")),
      body: IndexedStack(index: _currentPage, children: _pages),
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
    );
  }
}
