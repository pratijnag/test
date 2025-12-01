import 'package:flutter/material.dart';
import 'ui/screens/home_screen.dart';
import 'ui/screens/workout_screen.dart';
import 'ui/screens/diet_screen.dart';
import 'ui/screens/profile_screen.dart';

void main() {
  runApp(FitnessApp());
}

class FitnessApp extends StatefulWidget {
  @override
  _FitnessAppState createState() => _FitnessAppState();
}

class _FitnessAppState extends State<FitnessApp> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    HomeScreen(),
    WorkoutScreen(),
    DietScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _selectedIndex,
          selectedItemColor: Colors.blue,
          unselectedItemColor: Colors.grey,
          onTap: (index) {
            setState(() {
              _selectedIndex = index;
            });
          },
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: "Home",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.fitness_center),
              label: "Workout",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.restaurant),
              label: "Diet",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person),
              label: "Profile",
            ),
          ],
        ),
        body: _screens[_selectedIndex],
      ),
    );
  }
}
