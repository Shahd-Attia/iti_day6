import 'package:flutter/material.dart';
import '../model/food.dart';

class FoodTable extends StatefulWidget {

  const FoodTable({
    super.key,
    required this.foods,
    required this.selectedFoods,
    required this.onFoodTap,
  });

  final List<Food> foods;
  final Set<Food> selectedFoods;
  final Function(Food food, bool selected) onFoodTap;

  @override
  State<FoodTable> createState() => _FoodTableState();
}

class _FoodTableState extends State<FoodTable> {
  final List<DataColumn> columns = const[
    DataColumn(label: Text("Dessert {100g serving}")),
    DataColumn(label: Text("Calories"))
  ];
  int totalCalories = 0;


  
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.vertical,
      child: DataTable(
          columns: columns, 
          rows: widget.foods
              .map((food){
              return DataRow(
                  cells: [
                    DataCell(
                      Row(
                        children: [
                          Checkbox(
                              value: widget.selectedFoods.contains(food),
                              onChanged: (value){
                                setState(() {
                                  widget.onFoodTap(food, value!);
                                });
                              },
                          ),
                          Text(food.name),
                        ],
                      )
                    ),
                    DataCell(Text(food.calories.toString()))
                  ],
            );
          },
          ).toList(),
      ),
    );
  }
}
