// Set<String> todaysTasks = {'email', 'meeting', 'report', 'calls'};
// Set<String> completedTasks = {'email', 'calls'};

// Set<String> remainingTasks = todaysTasks.difference(completedTasks);
// print(remainingTasks);  // {meeting, report}

import 'dart:io';

void main() {
  // Read project name
  String? projectName = stdin.readLineSync();

  // Read planned tasks until "planned_done"
  Set<String> plannedTasks = <String>{};
  String? task;
  while ((task = stdin.readLineSync()) != "planned_done") {
    if (task != null) {
      plannedTasks.add(task);
    }
  }

  Set<String> completedTasks = <String>{};
  while ((task = stdin.readLineSync()) != "completed_done") {
    if (task != null) {
      completedTasks.add(task);
    }
  }

  print("Project: $projectName");
  print("Planned tasks: $plannedTasks");
  print("Completed tasks: $completedTasks");
  Set<String> remainingTasks = plannedTasks.difference(completedTasks);
  print('Remaining tasks: $remainingTasks');
  int tasksCompleted = completedTasks.length;
  int tasksRemaining = remainingTasks.length;
  print('Tasks completed: $tasksCompleted');
  print('Tasks remaining: $tasksRemaining');
  double progress = (tasksCompleted / plannedTasks.length) * 100;
  print('Progress: $progress% complete');
  if (tasksRemaining == 0) {
    print('Status: Project completed successfully');
  } else {
    print('Status: Project in progress - $tasksRemaining task(s) remaining');
  }
}
