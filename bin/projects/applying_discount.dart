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

  int successAddition = 0;
  int notFoundProduct = 0;
  print("Shopping Cart Operations:");

  String? product;
  while ((product = stdin.readLineSync()) != 'cart_done') {
    if (product != null) {
      if (productCatalog.containsKey(product)) {
        shoppingCart.add(product);
        successAddition++;
        print("Adding '$product': Item added to cart successfully");
      } else {
        notFoundProduct++;
        print("Adding '$product': Item not found in catalog");
      }
    }
  }
  String? discountThresholdInput = stdin.readLineSync();
  double discountThreshold =
      double.tryParse(discountThresholdInput ?? '0') ?? 0.0;
  String? discountRateInput = stdin.readLineSync();
  double discountRate = double.tryParse(discountRateInput ?? '0') ?? 0.0;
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
  Set<String> uniqueProducts = shoppingCart.toSet();
  int totalItems = shoppingCart.length;
  int uniqueProductsCount = uniqueProducts.length;

  print("Cart Summary:");
  print("Total items in cart: $totalItems");
  print('Unique products in cart: $uniqueProductsCount');
  print('Items successfully added: $successAddition');
  print('Items not found: $notFoundProduct');
  displayDiscountStatus(subTotal, discountThreshold, discountRate);
  print('Cart Status: Ready for checkout');
}

// FUNCTIONS

void displayDiscountStatus(
  double subTotal,
  double threshold,
  double discountRate,
) {
  if (subTotal >= threshold) {
    print(
      'Discount Status: ${discountRate.toStringAsFixed(0)}% discount applied',
    );
  } else {
    print('Discount Status: No discount applied');
  }
}

void printCartItems(List<dynamic> cart, Map<String, double> productCatalog) {
  for (var product in cart) {
    if (productCatalog.containsKey(product)) {
      double price = productCatalog[product]!;
      print("$product: \$${price.toStringAsFixed(2)}");
    }
  }
}

String applyDiscount(double subTotal, double threshold, double discountRate) {
  if (subTotal >= threshold) {
    double discountAmount = subTotal * discountRate / 100;
    double finalTotal = subTotal - discountAmount;
    return 'Subtotal (\$${subTotal.toStringAsFixed(2)}) meets threshold requirement \n'
        'Discount Applied: \$${discountAmount.toStringAsFixed(2)}\n'
        'Final Total: \$${finalTotal.toStringAsFixed(2)}';
  }
  return 'Subtotal (\$${subTotal.toStringAsFixed(2)}) does not meet threshold requirement\n'
      'Discount Applied: \$0.00\nFinal Total: \$${subTotal.toStringAsFixed(2)}';
}

double calculateSubTotal(List<dynamic> cart, Map<String, double> catalog) {
  double subTotal = 0.0;
  for (var product in cart) {
    if (catalog.containsKey(product)) {
      subTotal += catalog[product]!;
    }
  }
  return subTotal;
}
