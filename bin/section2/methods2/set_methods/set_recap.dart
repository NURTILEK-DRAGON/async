import 'dart:io';

void main() {
  // Read event name
  String? eventName = stdin.readLineSync();

  // Read first invitation list
  List<String> firstList = [];
  String? input;
  while ((input = stdin.readLineSync()) != "list1_done") {
    if (input != null) {
      firstList.add(input);
    }
  }

  // Read second invitation list
  List<String> secondList = [];
  while ((input = stdin.readLineSync()) != "list2_done") {
    if (input != null) {
      secondList.add(input);
    }
  }

  Set<String> firstSet = firstList.toSet();
  Set<String> secondSet = secondList.toSet();

  print("Event: $eventName");
  print("First invitation list: $firstSet");
  print("Second invitation list: $secondSet");

  Set<String> allUniqueGuests = firstSet.union(secondSet);
  print('All unique guests: $allUniqueGuests');

  Set<String> bothListGuests = firstSet.intersection(secondSet);
  print('Guests on both lists: $bothListGuests');

  Set<String> onlyFirstList = firstSet.difference(secondSet);
  print('Guests only on first list: $onlyFirstList');

  int totalUnique = allUniqueGuests.length;
  print('Total unique guests: $totalUnique');

  int duplicates = bothListGuests.length;
  print('Duplicate invitations: $duplicates');

  int firstListCount = onlyFirstList.length;
  print('First list only: $firstListCount');

  print('Status: Guest list analysis completed');
  // Add remaining output statements here
}
