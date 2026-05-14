import 'package:transign/main.dart';
import 'package:transign/core/services/local_storage_services.dart';

import 'package:flutter/material.dart';

class ProfileTab extends StatefulWidget {
  const ProfileTab({super.key});

  @override
  State<ProfileTab> createState() => _ProfileTabState();
}

class _ProfileTabState extends State<ProfileTab> {
  bool isDark = false;
 

@override
void initState() {
  super.initState();
  isDark = themeNotifier.value == ThemeMode.dark;
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffEFF0F1),

      appBar: AppBar(
        toolbarHeight: 150,
        backgroundColor: Color(0xff3F72D7),
        elevation: 0,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Profile",
              style: TextStyle(
                fontSize: 30,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 5),
            Text(
              "Manage your account and settings",
              style: TextStyle(fontSize: 17.5, color: Color(0xffD6E2F3)),
            ),
          ],
        ),
      ),

      body: Stack(
        children:[
          SingleChildScrollView(
          child: Column(
            children: [
              Container(
                height: 300,
                width: double.infinity,
                margin: EdgeInsets.all(16),
                padding: EdgeInsets.symmetric(vertical: 20, horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 10,
                      offset: Offset(0, 5),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(
                          colors: [Color(0xff5B6EFF), Color(0xff36CFC9)],
                        ),
                      ),
                      child: Icon(Icons.person, color: Colors.white, size: 40),
                    ),
                    SizedBox(height: 12),
                    Text(
                      "Eman Gamal",
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 6),
                    Text(
                      "eman.g@email.com",
                      style: TextStyle(color: Colors.grey),
                    ),
                    SizedBox(height: 16),
                    Divider(),
                    SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildItem("127", "Learned", Colors.blue),
                        _buildItem("42", "Days", Colors.teal),
                        _buildItem("15", "Badges", Colors.purple),
                      ],
                    ),
                  ],
                ),
              ),

              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text("Settings", style: TextStyle(fontSize: 25)),
              ),

              _buildSettingsCard(),

              SizedBox(height: 20),
            ],
          ),
        ),]
      ),
    );
  }

  // 🔹 Profile Card
  // Widget _buildProfileCard() {
  //   return
  // }

  // 🔹 Settings Card
  Widget _buildSettingsCard() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16),
      padding: EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)],
      ),
      child: Column(
        children: [
          _buildRow(
            icon: Icons.language,
            title: "Language",
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text("English", style: TextStyle(color: Colors.grey)),
                SizedBox(width: 5),
                Icon(Icons.arrow_forward_ios, size: 16),
              ],
            ),
          ),
          Divider(),

          _buildRow(
            icon: Icons.notifications_none,
            title: "Notifications",
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text("On", style: TextStyle(color: Colors.grey)),
                SizedBox(width: 5),
                Icon(Icons.arrow_forward_ios, size: 16),
              ],
            ),
          ),
          Divider(),

          _buildRow(
            icon: Icons.dark_mode_outlined,
            title: "Dark Mode",
            trailing: Switch(
              value: isDark,
             onChanged: (value) {
  setState(() => isDark = value);
  themeNotifier.value = value ? ThemeMode.dark : ThemeMode.light;
  LocalStorageServices.setBool('isDarkMode', value);
},
              
              activeThumbColor: Color(0xff3F72D7),
            ),
          ),
          Divider(),

          // 🔹 About
          _buildRow(
            icon: Icons.info_outline,
            title: "AboutTranSign",
            trailing: Icon(Icons.arrow_forward_ios, size: 16),
          ),
          Divider(),

          // 🔹 Logout
          GestureDetector(
            onTap: () {
              // logout logic
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.red.shade50,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(Icons.logout, color: Colors.red),
                  ),
                  SizedBox(width: 12),
                  Text(
                    "Logout",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: Colors.red,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // 🔹 Row Item (FIXED)
  Widget _buildRow({
    required IconData icon,
    required String title,
    required Widget trailing,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Expanded(
            child: Row(
              children: [
                Container(
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(icon, color: Colors.grey[700]),
                ),
                SizedBox(width: 12),
                Text(
                  title,
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                ),
              ],
            ),
          ),
          trailing,
        ],
      ),
    );
  }

  // 🔹 Stats Item
  Widget _buildItem(String number, String title, Color color) {
    return Column(
      children: [
        Text(
          number,
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        SizedBox(height: 4),
        Text(title, style: TextStyle(color: Colors.grey)),
      ],
    );
  }
}
