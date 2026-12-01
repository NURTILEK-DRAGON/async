void main() {
  // Test cases
  List<int> numbers = [5, 10, 15, 20, 25, 30];

  int result = sumWithCondition(numbers, 12, 50);
  print('Sum of numbers > 12 (max 50): $result');

  result = sumWithCondition(numbers, 8, 100);
  print('Sum of numbers > 8 (max 100): $result');
}

int sumWithCondition(List<int> numbers, int threshold, int maxSum) {
  int sum = 0;
  for (int number in numbers) {
    if (number > threshold) {
      sum += number;
      if (sum > maxSum) {
        break;
      }
    }
  }
  return sum;
}
