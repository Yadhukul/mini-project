import 'package:flutter/material.dart';
import 'package:income_expense/screens/chartscreen/chart_screen.dart';
import 'package:income_expense/screens/historyScreen/history_screen.dart';
import 'package:income_expense/screens/homescreen/home_screen.dart';
import 'package:income_expense/screens/settingsScreen/setttings_screen.dart';

class Bottombar extends StatefulWidget {
  final int userId; // store logged-in user id

  const Bottombar({super.key, required this.userId});

  @override
  State<Bottombar> createState() => _BottombarState();
}

class _BottombarState extends State<Bottombar> {
  int _currentIndex = 0;
  late final List<Widget> _pages;

  @override
  void initState() {
    super.initState();

    _pages = [
      HomeScreen(userId: widget.userId),
      HistoryScreen(userId: widget.userId),
      ChartScreen(userId: widget.userId),
      SettingsScreen(userId: widget.userId),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.blue,
        currentIndex: _currentIndex,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.white,
        onTap: (index) => setState(() => _currentIndex = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.history), label: 'History'),
          BottomNavigationBarItem(icon: Icon(Icons.bar_chart), label: 'Chart'),
          BottomNavigationBarItem(
              icon: Icon(Icons.settings_rounded), label: 'Settings'),
        ],
      ),
    );
  }
}
