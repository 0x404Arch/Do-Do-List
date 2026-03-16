class Note {
  String title;
  String description;
  String? filePath;

  Note({
    required this.title,
    required this.description,
    this.filePath,
  });
}