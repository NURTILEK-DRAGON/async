void main() {
  // This nullable String variable already has a non-null value
  String? username = 'DartLearner';
  int? userAge;
  String displayName = username;
  int displayAge = userAge!; // WOULD CAUSE ERROR

  // This will display the welcome message
  print('Welcome, $displayName!');
  print('Welcome, $displayAge!');
}
