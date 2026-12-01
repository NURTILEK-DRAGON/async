import 'dart:io';

void main() {
  // Read tournament name
  String? tournamentName = stdin.readLineSync();

  // Create a map to store player scores
  Map<String, int> playerScores = {};

  // Read existing player scores
  while (true) {
    String? input = stdin.readLineSync();
    if (input == "scores_done") break;

    String playerName = input!;
    String? scoreInput = stdin.readLineSync();
    int score = int.parse(scoreInput!);
    playerScores[playerName] = score;
  }

  // Store initial scores for display
  Map<String, int> initialScores = Map.from(playerScores);

  // Read new players to register
  List<String> newPlayers = [];
  while (true) {
    String? input = stdin.readLineSync();
    if (input == "players_done") break;
    newPlayers.add(input!);
  }

  int newPlayersAdded = 0;

  // Print the tournament registration report
  print("Tournament: $tournamentName");
  print("Initial Scores: $initialScores");
  print("Registration Process:");

  // Process each new player
  for (String player in newPlayers) {
    if (playerScores.containsKey(player)) {
      print(
        "Adding $player: Player already exists, keeping score ${playerScores[player]}",
      );
    } else {
      playerScores.putIfAbsent(player, () => 0);
      print("Adding $player: New player registered with score 0");
      newPlayersAdded++;
    }
  }

  print("Final Scores: $playerScores");
  print("Tournament Statistics:");

  // Calculate statistics
  int totalPlayers = playerScores.length;
  int playersAboveZero = playerScores.values.where((score) => score > 0).length;
  double totalScore = playerScores.values.reduce((a, b) => a + b).toDouble();
  double averageScore = totalScore / totalPlayers;

  print("Total registered players: $totalPlayers");
  print("Players with scores above 0: $playersAboveZero");
  print("New players added: $newPlayersAdded");
  print("Average score: $averageScore");
  print("Status: Registration completed successfully");
}
