// List<int> numbersWithDuplicates = [1, 2, 2, 3, 3, 3, 4, 5, 5];
// Set<int> uniqueNumbers = Set.from(numbersWithDuplicates);

// print(uniqueNumbers);  // {1, 2, 3, 4, 5}
// List<int> uniqueList = Set.from(numbersWithDuplicates).toList();
// print(uniqueList);  // [1, 2, 3, 4, 5]

import 'dart:io';

void main() {
  // Read survey title
  String? surveyTitle = stdin.readLineSync();

  List<String> originalResponses = [];
  String? response;
  while ((response = stdin.readLineSync()) != "responses_done") {
    if (response != null) {
      originalResponses.add(response);
    }
  }
  print("Survey: $surveyTitle");
  print("Original responses: $originalResponses");
  print('Total responses collected: ${originalResponses.length}');
  print('Converting to Set to remove duplicates...');
  Set<String> uniqueResponses = Set.from(originalResponses);
  print('Unique responses (Set): $uniqueResponses');
  print('Converting back to List...');
  List<String> cleanedResponses = uniqueResponses.toList();
  print('Cleaned responses: $cleanedResponses');
  int duplicatesRemoved =
      (originalResponses.length) - (cleanedResponses.length);
  print('Duplicates removed: $duplicatesRemoved');
  print('Final unique responses: ${uniqueResponses.length}');
  print('Status: Data cleaning completed successfully');
  // Add remaining print statements here
}
