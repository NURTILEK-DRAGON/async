// Map<String, double> inventory = {
//   'Laptop': 999.99,
//   'Mouse': 25.50,
//   'Keyboard': 75.00
// };

// // Remove the mouse from inventory
// inventory.remove('Mouse');
// print(inventory);  // {Laptop: 999.99, Keyboard: 75.0}

// // Trying to remove a non-existent item does nothing
// inventory.remove('Tablet');
// print(inventory);  // {Laptop: 999.99, Keyboard: 75.0}

import 'dart:io';

void main() {
  // Read service name
  String? serviceName = stdin.readLineSync();

  // Create a Map to store song titles and streaming counts
  Map<String, int> songLibrary = {};

  // Read song library data
  while (true) {
    String? input = stdin.readLineSync();
    if (input == "library_done") break;

    String songTitle = input!;
    String? streamCountStr = stdin.readLineSync();
    int streamCount = int.parse(streamCountStr!);
    songLibrary[songTitle] = streamCount;
  }

  // Read songs to remove
  List<String> songsToRemove = [];
  while (true) {
    String? input = stdin.readLineSync();
    if (input == "removal_done") break;
    songsToRemove.add(input!);
  }

  print("Service: $serviceName");
  print('Original Library: $songLibrary');
  print('Removal Process:');
  int songsBeforeRemoval = songLibrary.length;
  int successRemove = 0;
  int notFoundsongs = 0;
  int totalStreamLost = 0;
  for (var song in songsToRemove) {
    if (songLibrary.containsKey(song)) {
      print(
        "Removing '$song': Song removed (had ${songLibrary[song]} streams)",
      );
      totalStreamLost += songLibrary[song]!;
      songLibrary.remove(song);
      successRemove++;
    } else {
      print("Removing '$song': Song not found in library");
      notFoundsongs++;
    }
  }
  int remainingTotalStreams = 0;
  songLibrary.forEach(((key, value) {
    remainingTotalStreams += songLibrary[key]!;
  }));
  int songsAfterRemoval = songLibrary.length;
  print("Updated Library: $songLibrary");
  print("Library Statistics:");
  print("Songs before removal: $songsBeforeRemoval");
  print("Songs after removal: $songsAfterRemoval");
  print("Songs successfully removed: $successRemove");
  print("Songs not found: $notFoundsongs");
  print("Total streams lost: $totalStreamLost");
  print("Remaining total streams: $remainingTotalStreams");
  print("Status: Library update completed");
}
