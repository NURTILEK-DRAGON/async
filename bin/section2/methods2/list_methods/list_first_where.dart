// List<int> numbers = [1, 3, 8, 15, 22, 7];

// // Find the first even number
// int firstEven = numbers.firstWhere((number) => number % 2 == 0);
// print(firstEven);  // 8

import 'dart:io';

void main() {
  // Read department name
  String? department = stdin.readLineSync();

  // Read complaint priority levels until -1
  List<int> complaints = [];
  while (true) {
    int priority = int.parse(stdin.readLineSync()!);
    if (priority == -1) break;
    complaints.add(priority);
  }

  int urgentThreshold = int.parse(stdin.readLineSync()!);

  int? firstUrgent = complaints.firstWhere(
    (complaint) => complaint >= urgentThreshold,
    orElse: () => -1,
  );

  // Output the results
  print('Department: $department');
  print('All complaints: $complaints');
  print('Urgent threshold: $urgentThreshold');
  print('Searching for first complaint >= $urgentThreshold');
  // Print first urgent complaint result
  // Print status message
  if (firstUrgent == -1) {
    print('First urgent complaint: Not found');
    print('Status: No urgent complaints - continue normal processing');
  } else {
    print('First urgent complaint: $firstUrgent');
    print('Status: Urgent complaint found - immediate action required');
  }
}
