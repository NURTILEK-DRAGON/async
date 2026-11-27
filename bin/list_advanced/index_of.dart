import 'dart:io';

void main() {
  // Read library section name
  String? section = stdin.readLineSync();

  // Read book titles until empty string
  List<String> books = [];
  String? book;
  while ((book = stdin.readLineSync()) != null && book!.isNotEmpty) {
    books.add(book);
  }

  // Read the book to search for
  String? searchBook = stdin.readLineSync();

  // TODO: Write your code below
  // Use indexOf() method to find the position of the book
  int position = books.indexOf(searchBook!);
  // Print the results in the required format
  print('Library Section: $section');
  print('Books on shelf: $books');
  print('Searching for: $searchBook');
  print('Book found at position: $position');
  if (position >= 0) {
    print('Status: Book located successfully');
  } else {
    print('Status: Book not available');
  }
  // Print position and status based on your search results
}
