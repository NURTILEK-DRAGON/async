// Set<String> aliceFriends = {'Bob', 'Charlie', 'Diana', 'Eve'};
// Set<String> bobFriends = {'Alice', 'Charlie', 'Frank', 'Diana'};

// Set<String> mutualFriends = aliceFriends.intersection(bobFriends);
// print(mutualFriends);  // {Charlie, Diana}

import 'dart:io';

void main() {
  // Read first user's name
  String? user1Name = stdin.readLineSync();

  // Read first user's connections until "user1_done"
  Set<String> user1Connections = <String>{};
  String? connection;
  while ((connection = stdin.readLineSync()) != "user1_done") {
    if (connection != null) {
      user1Connections.add(connection);
    }
  }
  String? user2Name = stdin.readLineSync();

  Set<String> user2Connections = <String>{};
  while ((connection = stdin.readLineSync()) != "user2_done") {
    if (connection != null) {
      user2Connections.add(connection);
    }
  }

  print("User Analysis: Finding mutual connections");
  print("$user1Name's connections: $user1Connections");
  print("$user2Name's connections: $user2Connections");
  Set<String> mutualConnections = user1Connections.intersection(
    user2Connections,
  );
  print('Mutual connections: $mutualConnections');
  int totalMunual = mutualConnections.length;
  print('Total mutual connections: $totalMunual');
  if (totalMunual == 0) {
    print('Connection strength: None (no mutual connections)');
    print('Status: Users have no mutual connections');
  } else if (totalMunual == 1) {
    print('Connection strength: Weak (1 mutual connection)');
    print('Status: Users have mutual connections');
  } else {
    print('Connection strength: Strong (2+ mutual connections)');
    print('Status: Users have mutual connections');
  }
}
