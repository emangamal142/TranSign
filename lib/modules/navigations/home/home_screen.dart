import 'package:flutter/material.dart';

import '../../../core/widgets/custom_card_home.dart';
import '../../../core/widgets/progress_card.dart';
import '../Practice/practice_tap.dart';
import '../alphabet/alpabet_tab.dart';
import '../camera/camera_tap.dart';
import '../avatar/avatar_tab.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffEFF0F1),
      appBar: AppBar(
        toolbarHeight: 150,
        backgroundColor: Color(0xff3F72D7),
        centerTitle: false,
        elevation: 0,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Learn Sign Language",
                style: TextStyle(fontSize: 30, color: Colors.white, fontWeight: FontWeight.bold)),
            SizedBox(height: 5),
            Text("Choose a category to start learning",
                style: TextStyle(fontSize: 17.5, color: Color(0xffD6E2F3))),
          ],
        ),
      ),
      body: Stack(
        children: [
          Container(height: 80, color: Color(0xff3F72D7)),
          Padding(
            padding: const EdgeInsets.only(top: 20),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    children: [
                      Expanded(
                        child: CustomCard(
                          title: "Learning Mode",
                          subtitle: "Learn Alphabet A-Z in sign language",
                          icon: Icons.translate,
                          onTap: () => Navigator.push(context,
                              MaterialPageRoute(builder: (_) => AlpabetTab())),
                        ),
                      ),
                      SizedBox(width: 16),
                      Expanded(
                        child: CustomCard(
                          title: "Practice Mode",
                          subtitle: "Test your sign language skills",
                          icon: Icons.quiz,
                          onTap: () => Navigator.push(context,
                              MaterialPageRoute(builder: (_) => PracticeTap())),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 16),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    children: [
                      Expanded(
                        child: CustomCard(
                          title: "Sign → Text",
                          subtitle: "Translate gestures in real time",
                          icon: Icons.camera_alt,
                          onTap: () => Navigator.push(context,
                              MaterialPageRoute(builder: (_) => CameraTap())),
                        ),
                      ),
                      SizedBox(width: 16),
                      Expanded(
                        child: CustomCard(
                          title: "Text → Sign",
                          subtitle: "Type text and see the sign",
                          icon: Icons.sign_language,
                          onTap: () => Navigator.push(context,
                              MaterialPageRoute(builder: (_) => AvatarTap())),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 30),
                Container(
                  height: 130,
                  width: 380,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 10, spreadRadius: 2)],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Your Progress",
                            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                        SizedBox(height: 12),
                        ProgressCard(title: "Alphabet", percent: 0.65),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}