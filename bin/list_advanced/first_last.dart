import 'dart:io';

void main() {
  // Read playlist name
  String? playlistName = stdin.readLineSync();

  // Read songs until empty string
  List<String> songs = [];
  String? song;
  while ((song = stdin.readLineSync()) != null && song!.isNotEmpty) {
    songs.add(song);
  }

  // TODO: Write your code below
  // Use songs.first and songs.last to get the opening and closing tracks

  // Output the playlist analysis
  print("Playlist: $playlistName");
  print("Total songs: ${songs.length}");
  // Print opening and closing tracks here
  print('Opening track: ${songs.first}');
  print('Closing track: ${songs.last}');
}
