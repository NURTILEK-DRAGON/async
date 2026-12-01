import 'dart:io';

void main() {
  // Read class name
  String? className = stdin.readLineSync();

  List<int> scores = [];
  while (true) {
    int score = int.parse(stdin.readLineSync()!);
    if (score == -1) {
      break;
    }
    scores.add(score);
  }

  List<int> originalScores = List.from(scores);

  scores.removeWhere((s) => s < 60);

  // Print the results
  print('Class: $className');
  print('Original scores: $originalScores');
  print('Removed failing scores (below 60)');
  print('Passing scores: $scores');
  print('Students passed: ${scores.length}');
  print('Students failed: ${originalScores.length - scores.length}');
}
