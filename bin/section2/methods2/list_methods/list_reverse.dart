import 'dart:io';

void main() {
  // Read the reading list title
  String? title = stdin.readLineSync();
  List<String> books = [];
  String? book;
  while ((book = stdin.readLineSync()) != null && book!.isNotEmpty) {
    books.add(book);
  }

  print('Reading List: $title');
  print('Books in original order: $books');
  print('Books in reversed order: ${books.reversed}');
  print('Total books: ${books.length}');
}
