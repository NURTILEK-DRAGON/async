void main() {
  // NULL AWARE           ??
  String? heroName;
  print(heroName ?? 'Fanny');

  // NULL AWARE ACCESS    ?.

  // CONDITIONAL OPERATOR   :

  String fanny = 'Fanny';
  String? isFanny = fanny == 'Fanny' ? 'It"s Fanny' : 'It"s not Fanny';
  print(isFanny);
}
