import 'dart:io';

void main() {
  // Read class name
  String? className = stdin.readLineSync();

  // Read scores until -1 is encountered
  List<int> scores = [];
  while (true) {
    int score = int.parse(stdin.readLineSync()!);
    if (score == -1) break;
    scores.add(score);
  }

  // Read minimum passing score threshold
  int threshold = int.parse(stdin.readLineSync()!);

  // TODO: Write your code below
  // Use the where() method to filter scores >= threshold
  var filteredList = scores.where((score) => score >= threshold);
  int totalstudents = scores.length;
  int passingStudents = filteredList.length;
  double passRate = totalstudents > 0
      ? (passingStudents / totalstudents) * 100
      : 0.0;
  // Print the results in the required format
  print('Class: $className');
  print('Original scores: $scores');
  print('Minimum passing score: $threshold');
  print('Filtering scores >= $threshold');
  // Print passing scores, students passed count, and pass rate
  print('Passing scores: $filteredList');
  print('Students passed: ${filteredList.length} out of ${scores.length}');
  print('Pass rate: ${passRate.toStringAsFixed(2)}%');
}
