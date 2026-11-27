import 'dart:io';

void main() {
  // Read task list name
  String? taskListName = stdin.readLineSync();

  // Read existing tasks until empty string
  List<String> tasks = [];
  while (true) {
    String? task = stdin.readLineSync();
    if (task == null || task.isEmpty) {
      break;
    }
    tasks.add(task);
  }

  // Read urgent task and position
  String? urgentTask = stdin.readLineSync();
  int position = int.parse(stdin.readLineSync()!);

  // Store original tasks before insertion
  String originalTasks = tasks.toString();

  // TODO: Write your code below
  // Use the insert() method to add the urgent task at the specified position
  tasks.insert(position, urgentTask!);
  // Print the results in the required format
  print('Task List: $taskListName');
  print('Original tasks: $originalTasks');
  print('Inserted: $urgentTask at position $position');
  print('Updated tasks: $tasks');
  print('Total tasks: ${tasks.length}');
  // Print updated tasks and total count
}
