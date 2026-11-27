import 'dart:io';

void main() {
  // Read dataset name
  String? datasetName = stdin.readLineSync();

  // Read numbers until -999 is encountered
  List<int> originalData = [];
  while (true) {
    int? number = int.parse(stdin.readLineSync()!);
    if (number == -999) {
      break;
    }
    originalData.add(number);
  }

  // Print initial information
  print('Dataset: $datasetName');
  print('Original data: $originalData');

  // TODO: Write your code below
  // 1. Insert 100 at the beginning (position 0)
  originalData.insert(0, 100);
  print('Step 1: Inserted 100 at beginning');
  print('After insertion: $originalData');
  // 2. Remove all negative numbers using removeWhere()
  originalData.removeWhere((n) => n < 0);
  print('Step 2: Removed negative numbers');
  print('After removal: $originalData');
  // 3. Sort the list in ascending order using sort()
  originalData.sort();
  print('Step 3: Sorted in ascending order');
  print('After sorting: $originalData');

  // 4. Check if the list is empty using isEmpty
  String isEmptyList = (originalData.isEmpty)
      ? 'List is empty'
      : 'List is not empty';
  print('Final result: List is not empty');
  // 5. Print the results in the required format
  print('Processing complete: ${originalData.length} values remaining');
}
