import 'package:flutter/material.dart';
import 'profile/profile_tab.dart';
import 'Practice/practice_tap.dart';
import 'avatar/avatar_tab.dart';
import 'camera/camera_tap.dart';
import 'home/home_screen.dart';

class LayoutView extends StatefulWidget {
  const LayoutView({super.key});

  @override
  State<LayoutView> createState() => _LayoutViewState();
}

class _LayoutViewState extends State<LayoutView> {
  int currentIndex = 0;

  final List<Widget> tabs = [
    const HomeScreen(),
    const CameraTap(),
    const AvatarTap(),
    const PracticeTap(),
    const ProfileTab(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      resizeToAvoidBottomInset: false,
      body: tabs[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.white,
        type: BottomNavigationBarType.fixed,
        currentIndex: currentIndex,
        selectedItemColor: const Color(0xff1d0ed3),
        unselectedItemColor: Colors.grey[500],
        showSelectedLabels: true,
        showUnselectedLabels: true,
        selectedLabelStyle: const TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.bold,
        ),
        unselectedLabelStyle: const TextStyle(fontSize: 11),
        elevation: 12,
        onTap: (index) => setState(() => currentIndex = index),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined, size: 26),
            activeIcon: Icon(Icons.home, size: 26),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.camera_alt_outlined, size: 26),
            activeIcon: Icon(Icons.camera_alt, size: 26),
            label: "Camera",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.sign_language_outlined, size: 26),
            activeIcon: Icon(Icons.sign_language, size: 26),
            label: "Avatar",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.menu_book_outlined, size: 26),
            activeIcon: Icon(Icons.menu_book, size: 26),
            label: "Practice",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline, size: 26),
            activeIcon: Icon(Icons.person, size: 26),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}