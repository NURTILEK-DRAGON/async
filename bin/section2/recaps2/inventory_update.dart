import 'dart:io';

// мой ответ
void main() {
  // Read warehouse name
  String? warehouseName = stdin.readLineSync();

  // Read inventory items until "inventory_done"
  Map<String, int> inventory = {};
  while (true) {
    String? input = stdin.readLineSync();
    if (input == "inventory_done") break;

    String productName = input!;
    String? quantityStr = stdin.readLineSync();
    int quantity = int.tryParse(quantityStr!) ?? 0;
    inventory[productName] = quantity;
  }

  String? productToCheck = stdin.readLineSync();

  String? newProduct = stdin.readLineSync();

  String? productToRestock = stdin.readLineSync();

  String? additionalQuantityStr = stdin.readLineSync();
  int additionalQuantity = int.tryParse(additionalQuantityStr!) ?? 0;

  print("Warehouse: $warehouseName");
  print("Initial Inventory: $inventory");
  print("Inventory Operations:");
  if (inventory.containsKey(productToCheck)) {
    print("Checking for '$productToCheck': Product found in inventory");
  } else {
    print("Checking for '$productToCheck': Product not found in inventory");
  }
  if (inventory.containsKey(newProduct)) {
    print(
      "Adding '$newProduct': Product already exists, keeping stock ${inventory[newProduct]}",
    );
  } else {
    inventory.putIfAbsent(newProduct!, () => 50);
    print("Adding '$newProduct': New product added with default stock 50");
  }
  int? oldQuantity = inventory[productToRestock]!;
  inventory[productToRestock!] = oldQuantity + additionalQuantity;
  print(
    "Restocking '$productToRestock': Updated quantity from $oldQuantity to ${inventory[productToRestock]}",
  );
  print('Final Inventory: $inventory');
  print("Inventory Summary:");
  int totalProducts = inventory.length;
  int totalStockUnits = 0;
  inventory.forEach(((key, value) {
    totalStockUnits += value;
  }));
  int lowStockItems = inventory.values
      .where((quantity) => quantity < 30)
      .length;
  // Add your output statements here
  print("Total products: $totalProducts");
  print("Total stock units: $totalStockUnits");
  print("Low stock items (below 30): $lowStockItems");
  print('Products restocked: 1');
  print("Status: Inventory management completed");
}

// // ответ Эталона
// import 'dart:io';

// void main() {
//   // Read warehouse name
//   String? warehouseName = stdin.readLineSync();

//   // Read inventory items until "inventory_done"
//   Map<String, int> inventory = {};
//   while (true) {
//     String? input = stdin.readLineSync();
//     if (input == "inventory_done") break;

//     String productName = input!;
//     String? quantityStr = stdin.readLineSync();
//     int quantity = int.parse(quantityStr!);
//     inventory[productName] = quantity;
//   }

//   // Read product to check
//   String? productToCheck = stdin.readLineSync();

//   // Read new product to add
//   String? newProduct = stdin.readLineSync();

//   // Read product to restock
//   String? productToRestock = stdin.readLineSync();

//   // Read additional quantity
//   String? additionalQuantityStr = stdin.readLineSync();
//   int additionalQuantity = int.parse(additionalQuantityStr!);

//   // Store initial inventory for display
//   Map<String, int> initialInventory = Map.from(inventory);

//   // Check if product exists using containsKey()
//   bool productExists = inventory.containsKey(productToCheck);

//   // Add new product using putIfAbsent()
//   int? previousStock = inventory[newProduct];
//   inventory.putIfAbsent(newProduct!, () => 50);

//   // Update stock quantity for restocking
//   int oldStock = inventory[productToRestock]!;
//   inventory[productToRestock!] = oldStock + additionalQuantity;

//   // Calculate statistics
//   int totalProducts = inventory.length;
//   int totalStockUnits = inventory.values.reduce((a, b) => a + b);
//   int lowStockItems = inventory.values.where((quantity) => quantity < 30).length;

//   // Print the inventory management report
//   print("Warehouse: $warehouseName");
//   print("Initial Inventory: $initialInventory");
//   print("Inventory Operations:");

//   if (productExists) {
//     print("Checking for '$productToCheck': Product found in inventory");
//   } else {
//     print("Checking for '$productToCheck': Product not found in inventory");
//   }

//   if (previousStock != null) {
//     print("Adding '$newProduct': Product already exists, keeping stock $previousStock");
//   } else {
//     print("Adding '$newProduct': New product added with default stock 50");
//   }

//   print("Restocking '$productToRestock': Updated quantity from $oldStock to ${oldStock + additionalQuantity}");
//   print("Final Inventory: $inventory");
//   print("Inventory Summary:");
//   print("Total products: $totalProducts");
//   print("Total stock units: $totalStockUnits");
//   print("Low stock items (below 30): $lowStockItems");
//   print("Products restocked: 1");
//   print("Status: Inventory management completed");
// }
