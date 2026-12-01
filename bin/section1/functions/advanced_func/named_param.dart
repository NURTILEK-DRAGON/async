// Named Parameters

// Named parameters in Dart allow you to specify function parameters by name rather than position.
// They're defined using curly braces {} in the function declaration.
// They're optional by default.
// An optional named parameter with no default value
// is null when the call leaves it out,
// so its type must be nullable, such as String? or int?.

void main() {
  // These values are already defined for you
  String userName = 'Alice';
  int userAge = 25;

  greetUser(name: userName, age: userAge);
}

void greetUser({String? name, int? age = 34}) {
  print('Hello, $name! You are $age years old.');
}
