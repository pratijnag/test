import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Fitness Home"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(18.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Today's Summary", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            SizedBox(height: 20),

            Card(
              elevation: 3,
              child: ListTile(
                leading: Icon(Icons.directions_walk, size: 40),
                title: Text("Steps"),
                subtitle: Text("6,432"),
              ),
            ),

            Card(
              elevation: 3,
              child: ListTile(
                leading: Icon(Icons.local_fire_department, size: 40, color: Colors.red),
                title: Text("Calories Burned"),
                subtitle: Text("512 kcal"),
              ),
            ),

            Card(
              elevation: 3,
              child: ListTile(
                leading: Icon(Icons.access_time, size: 40, color: Colors.blue),
                title: Text("Active Minutes"),
                subtitle: Text("42 mins"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
