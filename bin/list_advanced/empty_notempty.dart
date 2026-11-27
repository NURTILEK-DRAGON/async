import 'dart:io';

void main() {
  // Read queue name
  String? queueName = stdin.readLineSync();

  // Read tasks until empty string is received
  List<String> tasks = [];
  String? task;
  while ((task = stdin.readLineSync()) != null && task!.isNotEmpty) {
    tasks.add(task);
  }

  // TODO: Write your code below
  // Use tasks.isEmpty and tasks.isNotEmpty properties to check the queue status
  // Determine the appropriate status message based on whether tasks exist

  // Output the results
  print('Queue: $queueName');
  print('Has tasks: ${tasks.isNotEmpty}');
  print('Is empty: ${tasks.isEmpty}');
  print('Task count: ${tasks.length}');
  if (tasks.isEmpty) {
    print('Status: No tasks to process');
  } else {
    print('Status: Ready for processing');
  }
  // Print has tasks, is empty, task count, and status
}
