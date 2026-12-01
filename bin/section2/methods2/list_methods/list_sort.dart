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

  List sortedDishes = List.from(dishes);
  sortedDishes.sort();
  // Calculate total dishes
  int totalDishes = dishes.length;
  print("Restaurant: $restaurantName");
  print("Original menu: $dishes");
  print("Sorted menu: $sortedDishes");
  print("Total dishes: $totalDishes");
  print("Status: Menu organized alphabetically");
}
