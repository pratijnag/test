import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Profile"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(18.0),
        child: Column(
          children: [
            CircleAvatar(
              radius: 50,
              child: Icon(Icons.person, size: 50),
            ),
            SizedBox(height: 20),
            Text("John Doe", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            SizedBox(height: 10),
            Text("Fitness Enthusiast", style: TextStyle(fontSize: 16, color: Colors.grey)),
            SizedBox(height: 30),

            ListTile(
              leading: Icon(Icons.flag),
              title: Text("Goal: Weight Loss"),
            ),
            ListTile(
              leading: Icon(Icons.speed),
              title: Text("Level: Beginner"),
            ),
            ListTile(
              leading: Icon(Icons.calendar_month),
              title: Text("Joined: Jan 2024"),
            ),
          ],
        ),
      ),
    );
  }
}
