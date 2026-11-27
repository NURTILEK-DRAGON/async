import 'dart:io';

void main() {
  // Read the blog post title
  String? title = stdin.readLineSync();

  // Read tags until "done" is entered
  List<String> allTags = [];
  String? tag;
  while ((tag = stdin.readLineSync()) != "done") {
    if (tag != null) {
      allTags.add(tag);
    }
  }

  // TODO: Write your code here
  // Create a Set from the tags list to get unique tags
  Set<String> uniqueTags = allTags.toSet();
  // Calculate the total number of unique tags
  int totalTags = uniqueTags.length;
  // Output the results
  print("Blog Post: $title");
  print("Tags added: $allTags");
  print('Unique tags: $uniqueTags');
  print('Total unique tags: $totalTags');
  print('Status: Blog post tagged successfully');
  // Print unique tags in Set format
  // Print total unique tags count
  // Print status message
}
