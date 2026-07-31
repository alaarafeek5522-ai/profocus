class Note {
  final String id;
  String title;
  String content;
  String category;
  String date;
  bool isStarred;
  DateTime updatedAt;

  Note({
    required this.id,
    required this.title,
    required this.content,
    this.category = 'دراسة',
    required this.date,
    this.isStarred = false,
    DateTime? updatedAt,
  }) : updatedAt = updatedAt ?? DateTime.now();

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'content': content,
    'category': category,
    'date': date,
    'isStarred': isStarred,
    'updatedAt': updatedAt.toIso8601String(),
  };

  factory Note.fromJson(Map<String, dynamic> json) => Note(
    id: json['id'],
    title: json['title'],
    content: json['content'],
    category: json['category'],
    date: json['date'],
    isStarred: json['isStarred'],
    updatedAt: DateTime.parse(json['updatedAt']),
  );
}
