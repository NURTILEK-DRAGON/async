void main() {
  // Your code here
  welcomeMessage();
  double firstNumber = 10.5;
  double secondNumber = 5.5;
  print('First number: $firstNumber');
  print('Second number: $secondNumber');
  String operation = '*';
  if (operation != '*' &&
      operation != '/' &&
      operation != '+' &&
      operation != '-') {
    print('Invalid operation. Using addition (+) as default.');
    operation = '+';
  }
  print('Operation: $operation');

  double? result;
  if (operation == '+') {
    result = firstNumber + secondNumber;
  } else if (operation == '-') {
    result = firstNumber - secondNumber;
  } else if (operation == '*') {
    result = firstNumber * secondNumber;
  } else if (operation == '/') {
    if (secondNumber == 0) {
      print('Error: Cannot divide by zero!');
      return;
    } else {
      result = firstNumber / secondNumber;
    }
  }
  print('Result: $result \n');
  print('Calculation Summary:');
  print('$firstNumber $operation $secondNumber = $result');
}

void welcomeMessage() {
  print('Welcome to the Simple Calculator!');
}
