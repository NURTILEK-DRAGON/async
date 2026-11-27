import 'dart:io';

void main() {
  // Read class name
  String? className = stdin.readLineSync();

  // Read scores until -1 is encountered
  List<int> scores = [];
  while (true) {
    int score = int.parse(stdin.readLineSync()!);
    if (score == -1) {
      break;
    }
    scores.add(score);
  }

  // Store original scores for display
  List<int> originalScores = List.from(scores);

  // TODO: Write your code below
  // Use removeWhere() method to remove scores below 60
  scores.removeWhere((s) => s < 60);

  // Print the results
  print('Class: $className');
  print('Original scores: $originalScores');
  print('Removed failing scores (below 60)');
  print('Passing scores: $scores');
  print('Students passed: ${scores.length}');
  print('Students failed: ${originalScores.length - scores.length}');
}
