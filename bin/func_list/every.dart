import 'dart:io';

void main() {
  // Read factory name
  String? factoryName = stdin.readLineSync();

  // Read quality scores until -1 is encountered
  List<int> qualityScores = [];
  while (true) {
    int score = int.parse(stdin.readLineSync()!);
    if (score == -1) {
      break;
    }
    qualityScores.add(score);
  }

  // Read minimum threshold
  int minThreshold = int.parse(stdin.readLineSync()!);

  // TODO: Write your code below
  // Use the every() method to check if all scores meet the minimum standard
  bool productScore = qualityScores.every((score) => score >= minThreshold);
  String displayStatus = productScore
      ? 'Batch approved for shipment'
      : 'Batch rejected - quality improvement required';
  // Print the results in the required format
  print('Factory: $factoryName');
  print('Quality scores: $qualityScores');
  print('Minimum standard: $minThreshold');
  print('Checking if all scores >= $minThreshold');
  print('All products passed: $productScore');
  print('Status: $displayStatus');
  // Print whether all products passed and the final status
}
