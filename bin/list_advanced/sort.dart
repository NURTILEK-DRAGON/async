import 'dart:io';

void main() {
  // Read restaurant name
  String? restaurantName = stdin.readLineSync();

  // Read dish names until empty string
  List<String> dishes = [];
  String? dish;
  while ((dish = stdin.readLineSync()) != null && dish!.isNotEmpty) {
    dishes.add(dish);
  }

  // TODO: Write your code below
  // Create a copy of the original list and sort it
  List sortedDishes = List.from(dishes);
  sortedDishes.sort();
  // Calculate total dishes
  int totalDishes = dishes.length;
  // Print the required output format

  print("Restaurant: $restaurantName");
  print("Original menu: $dishes");
  print("Sorted menu: $sortedDishes");
  print("Total dishes: $totalDishes");
  print("Status: Menu organized alphabetically");
}
