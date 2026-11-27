import 'dart:io';

void main() {
  // Read tournament name
  String? tournamentName = stdin.readLineSync();

  // Read team names until empty string
  List<String> teams = [];
  String? teamName;
  while ((teamName = stdin.readLineSync()) != null && teamName!.isNotEmpty) {
    teams.add(teamName);
  }

  // TODO: Shuffle the teams list for random matchups
  teams.shuffle();
  // Print each team on a separate line
  for (String team in teams) {
    print(team);
  }
}
