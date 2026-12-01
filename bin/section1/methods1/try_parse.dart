void main() {
  // This string is already defined for you
  String userInput = 'twenty five';

  int? userAge = int.tryParse(userInput) ?? 0;

  // Display the result
  if (userInput == 'twenty five') {
    print('Invalid age input. Using default age: $userAge');
  } else {
    print('Valid age input: $userAge');
  }
}
