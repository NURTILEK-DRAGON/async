import 'dart:io';

// MY SOLUTION
void main() {
  // Read store name
  String? storeName = stdin.readLineSync();

  // Initialize data structures
  Map<String, double> products = {};
  List<String> shoppingCart = [];

  while (true) {
    String? input = stdin.readLineSync();
    if (input == "products_done") {
      break;
    }
    String productName = input!;
    String? priceInput = stdin.readLineSync();
    double price = double.parse(priceInput!);

    // Add product to map
    products[productName] = price;
  }

  String expensiveItem = findExpItem(products);
  String cheapestItem = findCheapItem(products);
  String average = averagePrice(products);
  String cartStatus = shoppingCart.isEmpty ? 'Empty' : 'Not Empty';
  print('Store: $storeName');
  print("Product Catalog Setup:");
  print("Available Products: $products");
  print("Shopping Cart Initialized: $shoppingCart");
  print("System Status:");
  print("Total products available: ${products.length}");
  print("Cart status: $cartStatus");
  print(expensiveItem);
  print(cheapestItem);
  print(average);
  print("Setup Status: Shopping cart system ready for customers");
}

String findExpItem(Map<String, double> mapik) {
  String expensiveItem = '';
  double expensivePrice = double.negativeInfinity;
  for (var product in mapik.entries) {
    if (product.value > expensivePrice) {
      expensivePrice = product.value;
      expensiveItem = product.key;
    }
  }

  return "Most expensive item: $expensiveItem (\$${expensivePrice.toStringAsFixed(2)})";
}

String findCheapItem(Map<String, double> mapik) {
  String cheapestItem = '';
  double cheapestPrice = double.infinity;

  for (var product in mapik.entries) {
    if (product.value < cheapestPrice) {
      cheapestPrice = product.value;
      cheapestItem = product.key;
    }
  }

  return "Cheapest item: $cheapestItem (\$${cheapestPrice.toStringAsFixed(2)})";
}

String averagePrice(Map<String, double> mapik) {
  double sum = 0;
  int itemAmount = mapik.length;
  mapik.forEach(((key, value) {
    sum += value;
  }));
  double average = sum / itemAmount;
  return "Average product price: \$${average.toStringAsFixed(2)}";
}
