// void main() {
//   Map<String, Map<String, dynamic>> userProfiles = {
//     'alice': {'email': 'alice@example.com', 'age': 28},
//     'bob': {'email': 'bob@example.com', 'age': 32},
//   };

//   print(userProfiles['alice']!['email']); // alice@example.com
//   print(userProfiles['bob']!['age']);
//   print(userProfiles['alice']); // 32
// }

import 'dart:io';

void main() {
  // Read company name
  String? companyName = stdin.readLineSync();

  // Initialize nested map for employee directory
  Map<String, Map<String, dynamic>> employeeDirectory = {};

  // Read employee data until "employees_done"
  while (true) {
    String? input = stdin.readLineSync();
    if (input == "employees_done") {
      break;
    }
    String employeeId = input!;
    String? name = stdin.readLineSync();
    String? department = stdin.readLineSync();
    String? salaryStr = stdin.readLineSync();
    String? experienceStr = stdin.readLineSync();
    int salary = int.parse(salaryStr!);
    int experience = int.parse(experienceStr!);
    employeeDirectory[employeeId] = {
      'name': name,
      'department': department,
      'salary': salary,
      'experience': experience,
    };
  }
  String? lookupId = stdin.readLineSync();
  print('Company: $companyName');
  print('Employee Directory: $employeeDirectory');
  print('Employee Lookup ($lookupId):');
  String name = employeeDirectory[lookupId]!['name'];
  String department = employeeDirectory[lookupId]!['department'];
  int salary = employeeDirectory[lookupId]!['salary'];
  int experience = employeeDirectory[lookupId]!['experience'];
  print('Name: $name');
  print('Department: $department');
  print('Salary: \$$salary');
  print('Experience: $experience years');
  print('Department Analysis:');
  Map<String, int> departmentCount = {};
  int totalSalary = 0;
  int totalEmployees = employeeDirectory.length;
  for (var employee in employeeDirectory.values) {
    String dept = employee['department'];
    departmentCount[dept] = (departmentCount[dept] ?? 0) + 1;
    totalSalary += employee['salary'] as int;
  }
  int averageSalary = (totalSalary / totalEmployees).round();
  for (var dept in departmentCount.keys) {
    print('$dept employees: ${departmentCount[dept]}');
  }
  print('Total employees: $totalEmployees');
  print('Average salary: \$$averageSalary');
  print('Status: Employee directory processed successfully');
}

// import 'dart:io';

// void main() {
//   // Read company name
//   String? companyName = stdin.readLineSync();

//   // Initialize nested map for employee directory
//   Map<String, Map<String, dynamic>> employeeDirectory = {};

//   // Read employee data until "employees_done"
//   while (true) {
//     String? input = stdin.readLineSync();
//     if (input == "employees_done") {
//       break;
//     }

//     String employeeId = input!;
//     String? name = stdin.readLineSync();
//     String? department = stdin.readLineSync();
//     String? salaryStr = stdin.readLineSync();
//     String? experienceStr = stdin.readLineSync();

//     // Convert salary and experience to integers
//     int salary = int.parse(salaryStr!);
//     int experience = int.parse(experienceStr!);

//     // Create nested map structure for each employee and add to directory
//     employeeDirectory[employeeId] = {
//       'name': name,
//       'department': department,
//       'salary': salary,
//       'experience': experience
//     };
//   }

//   // Read employee ID to look up
//   String? lookupId = stdin.readLineSync();

//   // Display company name and employee directory
//   print('Company: $companyName');
//   print('Employee Directory: $employeeDirectory');

//   // Look up and display specific employee information
//   print('Employee Lookup ($lookupId):');
//   print('Name: ${employeeDirectory[lookupId]!['name']}');
//   print('Department: ${employeeDirectory[lookupId]!['department']}');
//   print('Salary: \$${employeeDirectory[lookupId]!['salary']}');
//   print('Experience: ${employeeDirectory[lookupId]!['experience']} years');

// // Calculate department statistics
// Map<String, int> departmentCount = {};
// int totalSalary = 0;
// int totalEmployees = employeeDirectory.length;

// for (var employee in employeeDirectory.values) {
//   String dept = employee['department'];
//   departmentCount[dept] = (departmentCount[dept] ?? 0) + 1;
//   totalSalary += employee['salary'] as int;
// }

//   // Calculate average salary
//   int averageSalary = (totalSalary / totalEmployees).round();

//   // Print department analysis
//   print('Department Analysis:');
//   for (var dept in departmentCount.keys) {
//     print('$dept employees: ${departmentCount[dept]}');
//   }
//   print('Total employees: $totalEmployees');
//   print('Average salary: \$$averageSalary');
//   print('Status: Employee directory processed successfully');
// }
