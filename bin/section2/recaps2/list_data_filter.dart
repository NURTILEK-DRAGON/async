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

  print('Dataset: $datasetName');
  print('Raw data: $rawData');
  print('Threshold: $threshold');
  print('Filtering values > $threshold');

  var filteredValues = rawData.where((value) => value > threshold);
  // Use map() to square each filtered value
  var squared = filteredValues.map((number) => number * number);
  // Use toList() to convert the result into a list
  List<int> resultList = squared.toList();
  print('Filtered values: $filteredValues');
  print('Squaring filtered values');
  print('Squared values: $squared');
  print('Final processed data: $resultList');
  print('Processing complete: ${resultList.length} values processed');
}
