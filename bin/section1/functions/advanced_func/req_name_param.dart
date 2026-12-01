void main() {
  // This function call is already set up for you
  String profile = createUserProfile(name: 'Alice', age: 30);
  print(profile);
}

String createUserProfile({required String? name, required int age}) {
  return 'User Profile: $name, $age years old';
}
