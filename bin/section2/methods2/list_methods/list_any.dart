// List<double> prices = [15.99, 45.50, 120.00, 8.75];

// // Check if any item costs more than $100
// bool hasExpensiveItem = prices.any((price) => price > 100);
// print(hasExpensiveItem);  // true

import 'dart:io';

void main() {
  // Read building name
  String? buildingName = stdin.readLineSync();

  // Read sensor readings until -1 is encountered
  List<int> sensorReadings = [];
  while (true) {
    int reading = int.parse(stdin.readLineSync()!);
    if (reading == -1) {
      break;
    }
    sensorReadings.add(reading);
  }

  int alertThreshold = int.parse(stdin.readLineSync()!);

  bool alert = sensorReadings.any((reading) => reading >= alertThreshold);
  String displayAlert = alert
      ? 'Security breach detected - immediate response required'
      : 'All systems normal - no threats detected';
  // Print the results in the required format
  print('Building: $buildingName');
  print('Sensor readings: $sensorReadings');
  print('Alert threshold: $alertThreshold');
  print('Checking for readings >= $alertThreshold');
  print('Alert triggered: $alert');
  print('Status: $displayAlert');
  // Print alert triggered result and status message
}
