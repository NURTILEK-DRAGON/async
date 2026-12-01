import 'dart:io';

void main() {
  // Read store name
  String? storeName = stdin.readLineSync();

  List<double> prices = [];
  while (true) {
    String? input = stdin.readLineSync();
    double price = double.parse(input!);
    if (price == -1) {
      break;
    }
    prices.add(price);
  }

  String? adjustmentInput = stdin.readLineSync();
  double adjustment = double.parse(adjustmentInput!);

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

// List<int> numbers = [1, 2, 3, 4, 5];

// // Transform each number by doubling it
// var doubled = numbers.map((number) => number * 2);
// print(doubled);  // (2, 4, 6, 8, 10)
