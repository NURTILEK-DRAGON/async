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

void printReciept(
  Map<String, double> productCatalog,
  List<String> cart,
  String? customerName,
  String? transactionId,
  double discountRate,
) {
  double subTotal = 0.0;
  // int spaces = 32 - item.length - priceStr.length;
  // print('$item${' ' * spaces}$priceStr');
  print('========================================');
  print('            FINAL RECEIPT');
  print('========================================');
  print('Transaction ID: $transactionId');
  print('Customer: $customerName');
  print('Date: 2024-01-15');
  print('Time: 14:30:25');
  print('----------------------------------------');
  print('ITEMS PURCHASED:');
  for (var product in cart) {
    if (productCatalog.containsKey(product)) {
      double price = productCatalog[product]!;
      String priceStr = '\$${price.toStringAsFixed(2)}';
      int spaces = 32 - product.length - priceStr.length;
      print('$product${' ' * spaces}$priceStr');
    }
  }
  print('----------------------------------------');
  for (var product in cart) {
    if (productCatalog.containsKey(product)) {
      subTotal += productCatalog[product]!;
    }
  }
  String subtotalStr = '\$${subTotal.toStringAsFixed(2)}';
  int subtotalSpaces = 32 - 'Subtotal:'.length - subtotalStr.length;

  double discountAmount = subTotal * discountRate / 100;
  String discountStr = '-\$${discountAmount.toStringAsFixed(2)}';
  String discountLabel = 'Discount (${discountRate.toStringAsFixed(0)}%):';
  int discountSpaces = 32 - discountLabel.length - discountStr.length;
  print('Subtotal:${' ' * subtotalSpaces}$subtotalStr');
  print('$discountLabel${' ' * discountSpaces}$discountStr');
  print('----------------------------------------');
  String totalStr = '\$${(subTotal - discountAmount).toStringAsFixed(2)}';
  int totalSpaces = 32 - 'TOTAL:'.length - totalStr.length;
  print('TOTAL:${' ' * totalSpaces}$totalStr');

  print('----------------------------------------');
  print('Payment Method: Cash');
  print('Items Count: ${cart.length}');
  print('Unique Products: ${cart.toSet().length}');
  print('Thank you for shopping with us!');
  print('========================================');
}
