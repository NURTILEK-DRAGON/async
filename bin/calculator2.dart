void main() {
  // List of calculation results
  List<Map<String, dynamic>> calculationResults = [
    {'type': 'Addition', 'num1': 10, 'num2': 5, 'result': 15},
    {'type': 'Subtraction', 'num1': 20, 'num2': 7, 'result': 13},
    {'type': 'Multiplication', 'num1': 4, 'num2': 6, 'result': 24},
  ];

  // Call the function to display results
  displayResults(calculationResults);
}

// TODO: Complete this function to display all calculation results
void displayResults(List<Map<String, dynamic>> results) {
  print('Calculation Results:');
  print('-------------------');
  for (var calculation in results) {
    print(
      '${calculation['type']}: ${calculation['num1']} and ${calculation['num2']} = ${calculation['result']}',
    );
  }

  // TODO: Loop through the results list and display each calculation
  // in the format: "[Type]: [num1] and [num2] = [result]"
}
