void main() {
  // Shopping cart with products
  List<Map<String, dynamic>> shoppingCart = [
    {'name': 'Laptop', 'price': 999.99, 'quantity': 1},
    {'name': 'Headphones', 'price': 59.99, 'quantity': 2},
    {'name': 'Mouse', 'price': 24.99, 'quantity': 1},
    {'name': 'Keyboard', 'price': 49.99, 'quantity': 1},
  ];

  Map<String, dynamic>? foundProduct = findProduct(shoppingCart, 'Headphones');
  print(
    'Found: ${foundProduct['name']} - \$${foundProduct['price']} (Quantity: ${foundProduct['quantity']})',
  );
  foundProduct = findProduct(shoppingCart, 'Monitor');
  print(
    'Found: ${foundProduct['name']} - \$${foundProduct['price']} (Quantity: ${foundProduct['quantity']})',
  );
}

Map<String, dynamic> findProduct(
  List<Map<String, dynamic>> cart,
  String productName,
) {
  for (var product in cart) {
    if (product['name'] == productName) {
      return product;
    }
  }
  return {};
}
