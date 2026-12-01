import 'dart:io';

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
        print("Adding '$product': Item not available in store");
      }
    }
  }
  print("Cart Contents: $shoppingCart");
  // COST CALCULATION
  print("Cost Calculation:");
  printCartItems(shoppingCart, productCatalog);

  String totalCost = calculateTotalCost(shoppingCart, productCatalog);
  print(totalCost);
  Set<String> uniqueProducts = shoppingCart.toSet();
  int totalItems = shoppingCart.length;
  int uniqueProductsCount = uniqueProducts.length;
  print("Cart Summary:");
  print("Total items in cart: $totalItems");
  print('Unique products in cart: $uniqueProductsCount');
  print('Items successfully added: $successAddition');
  print('Items not found: $notFoundProduct');
  print('Cart Status: Ready for checkout');
}

void printCartItems(List<dynamic> cart, Map<String, double> productCatalog) {
  for (var product in cart) {
    if (productCatalog.containsKey(product)) {
      double price = productCatalog[product]!;
      print("$product: \$${price.toStringAsFixed(2)}");
    }
  }
}

String calculateTotalCost(
  List<dynamic> cart,
  Map<String, double> productCatalog,
) {
  double totalCost = 0.0;
  for (var product in cart) {
    if (productCatalog.containsKey(product)) {
      totalCost += productCatalog[product]!;
    }
  }
  return "Total Cost: \$${totalCost.toStringAsFixed(2)}";
}
