import 'package:flutter/material.dart';
import '../../../core/widgets/custom_card_common_words.dart';

class CommonTab extends StatelessWidget {
  const CommonTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        toolbarHeight: 150,
        backgroundColor: Color(0xff3F72D7),
        centerTitle: false,
        elevation: 0,
        iconTheme: IconThemeData(
          color: Colors.white,
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Common Words",
              style: TextStyle(
                fontSize: 30,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 5),
            Text(
              "Learn essential signs and phrases",
              style: TextStyle(fontSize: 17.5, color: Color(0xffD6E2F3)),
            ),
          ],
        ),
      ),

      body: ListView(
        children: [
          CustomCardCommonWords(
            title: "Hello",
            subtitle: "Greeting",
            icon: Icons.waving_hand,
          ),

          CustomCardCommonWords(
            title: "Thank You",
            subtitle: "Courtesy",
            icon: Icons.waving_hand,
          ),

          CustomCardCommonWords(
            title: "Yes",
            subtitle: "Response",
            icon: Icons.waving_hand,
          ),

          CustomCardCommonWords(
            title: "No",
            subtitle: "Response",
            icon: Icons.waving_hand,
          ),

          CustomCardCommonWords(
            title: "Sorry",
            subtitle: "Courtesy",
            icon: Icons.waving_hand,
          ),

          CustomCardCommonWords(
            title: "Please",
            subtitle: "Courtesy",
            icon: Icons.waving_hand,
          ),

          CustomCardCommonWords(
            title: "Good Morning",
            subtitle: "Greeting",
            icon: Icons.waving_hand,
          ),

          CustomCardCommonWords(
            title: "Goodbye",
            subtitle: "Greeting",
            icon: Icons.waving_hand,
          ),

          CustomCardCommonWords(
            title: "Help",
            subtitle: "Essential",
            icon: Icons.waving_hand,
          ),

          CustomCardCommonWords(
            title: "Water",
            subtitle: "Essential",
            icon: Icons.waving_hand,
          ),

          SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Container(
              height: 200,
              decoration: BoxDecoration(
                color: Color(0xffE2EEF5),
                borderRadius: BorderRadius.circular(15),
                border: Border.all(color: Color(0xff3F72D7), width: 2),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(15.0),
                    child: Text(
                      "Daily Challenge",
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(15.0),
                    child: Text(
                      "Master 3 new words today to unlock\nyour achievement badge!",
                      style: TextStyle(color: Colors.black, fontSize: 16),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(15.0),
                    child: Text(
                      "Start Challenge...",
                      style: TextStyle(color: Color(0xff3F72D7), fontSize: 18),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 30),
        ],
      ),
    );
  }
}