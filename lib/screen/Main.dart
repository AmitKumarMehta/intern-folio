import 'package:flutter/material.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:intern_folio/screen/announcement.dart';
import 'package:intern_folio/screen/dashboard.dart';
import 'package:intern_folio/screen/leaderboard.dart';

// Dummy pages


class Main extends StatefulWidget {
  const Main({super.key});

  @override
  State<Main> createState() => _MainState();
}

class _MainState extends State<Main> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    Dashboard(),
    Leaderboard(),
    Announcement(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: CurvedNavigationBar(
        index: _currentIndex,
        backgroundColor:   Color(0xFF6dd5ed),
        color: Color(0xFF2193b0),
        animationDuration: const Duration(milliseconds: 300),
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          Icon(Icons.dashboard, color: Colors.white,size: 30,),
          Icon(Icons.leaderboard, color: Colors.white),
          Icon(Icons.announcement, color: Colors.white),
        ],
      ),
    );
  }
}


