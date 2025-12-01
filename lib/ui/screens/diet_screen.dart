import 'package:flutter/material.dart';

class DietScreen extends StatelessWidget {
  final List<String> meals = [
    "Breakfast: Oatmeal + Eggs",
    "Lunch: Chicken + Rice + Salad",
    "Snack: Fruits",
    "Dinner: Soup + Vegetables",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Diet Plan"),
      ),
      body: ListView.builder(
        itemCount: meals.length,
        itemBuilder: (context, index) {
          return Card(
            elevation: 3,
            margin: EdgeInsets.all(10),
            child: ListTile(
              leading: Icon(Icons.restaurant),
              title: Text(
                meals[index],
                style: TextStyle(fontSize: 18),
              ),
            ),
          );
        },
      ),
    );
  }
}
