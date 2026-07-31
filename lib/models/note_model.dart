class Note {
  final String id;
  String title;
  String content;
  String category;
  String date;
  bool isStarred;

  Note({
    required this.id,
    required this.title,
    required this.content,
    this.category = 'دراسة',
    required this.date,
    this.isStarred = false,
  });
}
