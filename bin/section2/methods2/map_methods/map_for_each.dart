// Map<String, int> studentScores = {
//   'Alice': 85,
//   'Bob': 92,
//   'Charlie': 78
// };

// studentScores.forEach((name, score) {
//   print('$name scored $score points');
// });

import 'dart:io';

void main() {
  // Read restaurant name
  String? restaurantName = stdin.readLineSync();

  // Create a Map to store menu items and their sales amounts
  Map<String, int> salesData = {};

  // Read menu items and sales amounts until "sales_done"
  while (true) {
    String? input = stdin.readLineSync();
    if (input == "sales_done") {
      break;
    }
    String menuItem = input!;
    String? salesAmountStr = stdin.readLineSync();
    int salesAmount = int.parse(salesAmountStr!);
    salesData[menuItem] = salesAmount;
  }

  print("Restaurant: $restaurantName");
  print("Daily Sales Report:");
  int revenue = 0;
  String bestItem = salesData.keys.first;
  int bestItemPrice = salesData[bestItem]!;

  salesData.forEach((menuItem, price) {
    print('$menuItem: \$$price');
    revenue += price;
  });

  salesData.forEach((menuItem, price) {
    if (price > bestItemPrice) {
      bestItemPrice = price;
      bestItem = menuItem;
    }
  });
  print('Total Revenue: \$$revenue');
  print('Best Selling Item: $bestItem (\$$bestItemPrice)');
  print('Status: Sales report generated successfully');
}
