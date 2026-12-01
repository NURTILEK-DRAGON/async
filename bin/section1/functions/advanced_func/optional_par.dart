void main() {
  // These variables are already defined for you
  String person1 = "John";
  String person2 = "Smith";
  String title = "Dr.";
  print(greet(person1));
  print(greet(person2, title));
}

String greet(String name, [String? title = '']) {
  if (title!.isNotEmpty) {
    return 'Hello, $title $name!';
  } else {
    return 'Hello, $name!';
  }
}
