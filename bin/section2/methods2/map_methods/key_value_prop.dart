import 'dart:io';

void main() {
  // Read library name
  String? libraryName = stdin.readLineSync();

  // Create a Map to store book titles and publication years
  Map<String, int> bookCatalog = {};

  // Read book titles and years until "catalog_done"
  while (true) {
    String? input = stdin.readLineSync();
    if (input == "catalog_done") {
      break;
    }

    String bookTitle = input!;
    String? yearInput = stdin.readLineSync();
    int publicationYear = int.parse(yearInput!);
    bookCatalog[bookTitle] = publicationYear;
  }

  Iterable<String> allBookTitles = bookCatalog.keys.toList();
  Iterable<int> allPublicaionYears = bookCatalog.values.toList();
  int totalBooks = allBookTitles.length;
  int oldestBook = bookCatalog.values.first;
  int newestBook = bookCatalog.values.first;
  bookCatalog.forEach((key, value) {
    if (value < oldestBook) {
      oldestBook = value;
    }
    if (value > newestBook) {
      newestBook = value;
    }
  });
  int collectionSpan = newestBook - oldestBook;
  print("Library: $libraryName");
  print("Book Collection Analysis:");
  print("All book titles: $allBookTitles");
  print('All publication years: $allPublicaionYears');
  print('Total books in collection: $totalBooks');
  print('Oldest book year: $oldestBook');
  print('Newest book year: $newestBook');
  print('Collection span: $collectionSpan years');
  print('Status: Library catalog analysis completed');
  // Add your output statements here
}
