void main() {
  // Map of student names and their scores
  Map<String, int> studentScores = {'Alice': 95, 'Bob': 85, 'Charlie': 90};
  studentScores['David'] = 82;

  studentScores['Alice'] = 97;
  // Print the updated map
  print(studentScores);
}
