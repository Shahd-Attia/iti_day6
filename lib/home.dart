import 'package:flutter/material.dart';
import 'package:iti_day6/widgets/food_table.dart';
import 'constants/app_constants.dart';
import 'model/food.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  Set<Food> selectedFoods = {};
  int totalCalories = 0;

  void tapFood(Food food, bool selected){
    setState(() {
      if(selected){
        selectedFoods.add(food);
      }
      else{
        selectedFoods.remove(food);
      }
      totalCalories = selectedFoods.fold(0, (sum, food)=> sum + food.calories);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Data tables")),
      body: Column(
        children: [
          Expanded(
              child: FoodTable(
                  foods: foods,
                  selectedFoods: selectedFoods,
                  onFoodTap: tapFood)),
          Container(
            padding: EdgeInsets.all(16),
            child: Text('Total calories: $totalCalories',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.purple),
            ),
          )
        ],
      ),
    );

  }
}
