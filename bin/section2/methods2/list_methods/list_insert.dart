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

  String? urgentTask = stdin.readLineSync();
  int position = int.parse(stdin.readLineSync()!);

  // Store original tasks before insertion
  String originalTasks = tasks.toString();

  tasks.insert(position, urgentTask!);

  print('Task List: $taskListName');
  print('Original tasks: $originalTasks');
  print('Inserted: $urgentTask at position $position');
  print('Updated tasks: $tasks');
  print('Total tasks: ${tasks.length}');
  // Print updated tasks and total count
}
