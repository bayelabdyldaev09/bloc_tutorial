import 'package:bloc_tutorials/pages/challenge_page.dart';
import 'package:bloc_tutorials/pages/home_page.dart';
import 'package:bloc_tutorials/pages/settings_page.dart';
import 'package:flutter/material.dart';

class Skeleton extends StatefulWidget {
  const Skeleton({super.key});

  @override
  State<Skeleton> createState() => _SkeletonState();
}

class _SkeletonState extends State<Skeleton> {
  int index = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: index,
        children: [HomePage(), SettingsPage(), ChallengePage()],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index,
        fixedColor: Colors.teal,
        backgroundColor: Colors.white,
        onTap: (value) {
          setState(() {
            index = value;
          });
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Settings',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.calculate), label: 'Calc'),
        ],
      ),
    );
  }
}
