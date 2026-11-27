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

  // Read urgent threshold
  int urgentThreshold = int.parse(stdin.readLineSync()!);

  // TODO: Write your code below
  // Use firstWhere() method to find the first complaint >= urgentThreshold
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
  if (firstUrgent == -1) {
    print('First urgent complaint: Not found');
    print('Status: No urgent complaints - continue normal processing');
  } else {
    print('First urgent complaint: $firstUrgent');
    print('Status: Urgent complaint found - immediate action required');
  }
}
