import '../models/my_functions.dart';

import 'dart:io'; // first line of code

// MY SOLUTION

void main() {
  Map<String, double> productCatalog = {
    'Apple': 1.50,
    'Banana': 0.80,
    'Orange': 2.00,
    'Milk': 3.25,
    'Laptop': 999.99,
    'Mouse': 25.50,
    'Keyboard': 75.00,
    'Novel': 12.99,
    'Magazine': 4.50,
    'Textbook': 89.00,
  };
  //   Map<String, double> products = {};
  List<String> shoppingCart = [];

  print("Shopping Cart Operations:");

  String? product;
  while ((product = stdin.readLineSync()) != 'cart_done') {
    if (product != null) {
      if (productCatalog.containsKey(product)) {
        shoppingCart.add(product);
        print("Adding '$product': Item added to cart successfully");
      } else {
        print("Adding '$product': Item not found in catalog");
      }
    }
  }
  String? discountThresholdInput = stdin.readLineSync();
  double discountThreshold =
      double.tryParse(discountThresholdInput ?? '0') ?? 0.0;
  String? discountRateInput = stdin.readLineSync();
  double discountRate = double.tryParse(discountRateInput ?? '0') ?? 0.0;
  String? customerName = stdin.readLineSync();
  String? transactionId = stdin.readLineSync();
  print("Cart Contents: $shoppingCart");
  // COST CALCULATION
  print("Cost Calculation:");

  printCartItems(shoppingCart, productCatalog);

  double subTotal = calculateSubTotal(shoppingCart, productCatalog);

  print("Subtotal: \$${subTotal.toStringAsFixed(2)}");

  String discountAnalysis = applyDiscount(
    subTotal,
    discountThreshold,
    discountRate,
  );
  print("Discount Analysis:");
  print("Threshold: \$${discountThreshold.toStringAsFixed(2)}");
  print("Discount Rate: ${discountRate.toStringAsFixed(0)}%");
  print(discountAnalysis);
  printReciept(
    productCatalog,
    shoppingCart,
    customerName,
    transactionId,
    discountRate,
  );
}
