import 'dart:io';

void main() {
  // Read system name
  String? systemName = stdin.readLineSync();

  // Create a Map to store usernames and their permission levels
  Map<String, String> userDatabase = {};

  while (true) {
    String? input = stdin.readLineSync();
    if (input == "users_done") {
      break;
    }
    String username = input!;
    String? permission = stdin.readLineSync();
    userDatabase[username] = permission!;
  }

  String? usernameToCheck = stdin.readLineSync();
  String? permissionToVerify = stdin.readLineSync();
  bool hasUser = userDatabase.containsKey(usernameToCheck);
  bool hasPermission = userDatabase.containsValue(permissionToVerify);
  bool hasUserPermission = userDatabase[usernameToCheck] == permissionToVerify;
  var hasAdmin = userDatabase[usernameToCheck];

  // Print the authentication analysis
  print("System: $systemName");
  print("User Database: $userDatabase");
  print("Authentication Check:");

  if (hasUser) {
    print("Username '$usernameToCheck' exists: $hasUser");
    print("Permission '$permissionToVerify' exists in system: $hasPermission");
    if (hasUserPermission) {
      print(
        "User '$usernameToCheck' has permission '$permissionToVerify': $hasUserPermission",
      );
      // CHECK USER'S PERMISSION
      // IF IT'S ADMIN
      if (hasAdmin == 'admin' ||
          hasAdmin == 'administrator' ||
          hasAdmin == 'staff') {
        print(
          'Access Status: GRANTED - User authenticated with valid permissions',
        );
        print('Security Level: High (admin access detected)');
      } else {
        // IF IT'S NOT ADMIN()
        print(
          'Access Status: GRANTED - User authenticated with valid permissions',
        );
        print('Security Level: Medium (standard access)');
      }
    } else {
      // medium level 1
      print(
        "User '$usernameToCheck' has permission '$permissionToVerify': $hasUserPermission",
      );
      print('Access Status: DENIED - Permission level not available');
      print('Security Level: Medium (valid user, invalid permission)');
    }
  } else if (!hasUser) {
    print("Username '$usernameToCheck' exists: $hasUser");
    print("Permission '$permissionToVerify' exists in system: $hasPermission");
    print(
      "User '$usernameToCheck' has permission '$permissionToVerify': $hasUserPermission",
    );
    print('Access Status: DENIED - Username not found in system');
    print('Security Level: Low (user not registered)');
  }
}
