class StudyNote {
  final String id;
  String title;
  String content;
  String color;
  String icon;
  DateTime updatedAt;

  StudyNote({
    required this.id,
    required this.title,
    required this.content,
    this.color = 'yellow',
    this.icon = 'edit',
    DateTime? updatedAt,
  }) : updatedAt = updatedAt ?? DateTime.now();

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'content': content,
    'color': color,
    'icon': icon,
    'updatedAt': updatedAt.toIso8601String(),
  };

  factory StudyNote.fromJson(Map<String, dynamic> json) => StudyNote(
    id: json['id'],
    title: json['title'],
    content: json['content'],
    color: json['color'] ?? 'yellow',
    icon: json['icon'] ?? 'edit',
    updatedAt: DateTime.parse(json['updatedAt']),
  );
}
