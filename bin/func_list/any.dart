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

  // Read alert threshold
  int alertThreshold = int.parse(stdin.readLineSync()!);

  // TODO: Write your code below
  // Use the any() method to check if any sensor reading is >= alert threshold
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
