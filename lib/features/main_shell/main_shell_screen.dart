import 'package:flutter/material.dart';
import '../../shared_widgets/floating_nav_bar.dart';
import '../garden_home/garden_home_screen.dart';
import '../tasks/tasks_screen.dart';
import '../timer_mood/timer_mood_screen.dart';

/// Main 3-tab shell hosting الرئيسية, مهامي, and التوقيت with a floating pill bar.
class MainShellScreen extends StatefulWidget {
  const MainShellScreen({super.key});

  @override
  State<MainShellScreen> createState() => _MainShellScreenState();
}

class _MainShellScreenState extends State<MainShellScreen> {
  int _currentIndex = 0;

  static const List<Widget> _screens = [
    GardenHomeScreen(),
    TasksScreen(),
    TimerMoodScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          IndexedStack(
            index: _currentIndex,
            children: _screens,
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: FloatingNavBar(
              currentIndex: _currentIndex,
              onTap: (index) => setState(() => _currentIndex = index),
            ),
          ),
        ],
      ),
    );
  }
}
