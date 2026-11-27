import 'dart:io';

void main() {
  // Read store name
  String? storeName = stdin.readLineSync();

  // Read prices until -1 is encountered
  List<double> prices = [];
  while (true) {
    String? input = stdin.readLineSync();
    double price = double.parse(input!);
    if (price == -1) {
      break;
    }
    prices.add(price);
  }

  // Read percentage adjustment
  String? adjustmentInput = stdin.readLineSync();
  double adjustment = double.parse(adjustmentInput!);

  // TODO: Write your code below
  // Use the map() method to apply percentage adjustment to all prices
  // Formula: originalPrice * (1 + percentage / 100)
  var percentageAdjust = prices.map((p) => p * (1 + adjustment / 100));
  // Output the results
  print('Store: $storeName');
  print('Original prices: $prices');
  print('Applying $adjustment% adjustment');
  // Print adjusted prices in parentheses format
  print('Adjusted prices: $percentageAdjust');
  // Print total items processed
  print('Total items processed: ${prices.length}');
  // Print status message
  print('Status: Price adjustment completed');
}
