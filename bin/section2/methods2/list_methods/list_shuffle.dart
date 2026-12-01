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

  teams.shuffle();
  print('Tournament: $tournamentName');
  // Print each team on a separate line
  for (String team in teams) {
    print(team);
  }
}
