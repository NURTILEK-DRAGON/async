import 'dart:io';

void main() {
  // Read library name
  String? libraryName = stdin.readLineSync();

  // Read book titles until empty string
  List<String> books = [];
  while (true) {
    String? book = stdin.readLineSync();
    if (book == null || book.isEmpty) break;
    books.add(book);
  }

  // Read book genres until empty string
  List<String> genres = [];
  while (true) {
    String? genre = stdin.readLineSync();
    if (genre == null || genre.isEmpty) break;
    genres.add(genre);
  }

  // Read preferred genre
  String? preferredGenre = stdin.readLineSync();

  // TODO: Write your code below
  // Use where() method to filter books by preferred genre
  var preferredIterable = books.where((book) {
    int index = books.indexOf(book);
    return genres[index] == preferredGenre;
  });
  // Use toList() method to convert the filtered iterable to a list
  List<String> preferredList = preferredIterable.toList();
  // Print the results in the required format
  print('Library: $libraryName');
  print('All books: $books');
  print('All genres: $genres');
  print('Filtering by genre: $preferredGenre');
  // Print filtered books (iterable) and recommended books (list)
  print('Filtered books (iterable): $preferredIterable');
  // Print total recommendations and status
  print('Recommended books (list): $preferredList');
  print('Total recommendations: ${preferredList.length}');
  print('Status: Recommendations ready');
}
