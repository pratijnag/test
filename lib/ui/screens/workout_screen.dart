import 'package:flutter/material.dart';

class WorkoutScreen extends StatelessWidget {
  final List<String> workouts = [
    "Push Ups - 3 sets",
    "Pull Ups - 2 sets",
    "Squats - 3 sets",
    "Lunges - 2 sets",
    "Plank - 1 min",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Workout Routines"),
      ),
      body: ListView.builder(
        itemCount: workouts.length,
        itemBuilder: (context, index) {
          return Card(
            elevation: 3,
            margin: EdgeInsets.all(10),
            child: ListTile(
              title: Text(workouts[index], style: TextStyle(fontSize: 18)),
              leading: Icon(Icons.fitness_center),
            ),
          );
        },
      ),
    );
  }
}
