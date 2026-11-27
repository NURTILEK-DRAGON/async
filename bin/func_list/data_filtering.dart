import 'dart:io';

void main() {
  // Read dataset name
  String? datasetName = stdin.readLineSync();

  // Read raw data values until -1 is encountered
  List<int> rawData = [];
  while (true) {
    int value = int.parse(stdin.readLineSync()!);
    if (value == -1) break;
    rawData.add(value);
  }

  // Read threshold value
  int threshold = int.parse(stdin.readLineSync()!);

  // Display initial information
  print('Dataset: $datasetName');
  print('Raw data: $rawData');
  print('Threshold: $threshold');
  print('Filtering values > $threshold');

  // TODO: Write your code below
  // Use where() to filter values greater than threshold
  var whereValues = rawData.where((value) => value > threshold);
  // Use map() to square each filtered value
  var squared = whereValues.map((number) => number * number);
  // Use toList() to convert the result into a list
  List<int> resultList = squared.toList();
  // Print the results in the required format
  // Remember to show filtered values in parentheses format
  // Show squared values in parentheses format
  // Show final processed data in square brackets format
  // Print processing complete message with count
}
