import 'dart:io';

void main() {
  // Read the reading list title
  String? title = stdin.readLineSync();

  // Read book titles until empty string
  List<String> books = [];
  String? book;
  while ((book = stdin.readLineSync()) != null && book!.isNotEmpty) {
    books.add(book);
  }

  // TODO: Write your code here
  // Use the .reversed property to create a reversed view of the books list
  // Print the output in the required format
  print('Reading List: $title');
  print('Books in original order: $books');
  print('Books in reversed order: ${books.reversed}');
  print('Total books: ${books.length}');
}
