class Task {
  final String id;
  String title;
  String time;
  bool isCompleted;
  String category;
  String icon;
  DateTime createdAt;
  DateTime? completedAt;

  Task({
    required this.id,
    required this.title,
    required this.time,
    this.isCompleted = false,
    this.category = 'دراسة',
    this.icon = 'school',
    DateTime? createdAt,
    this.completedAt,
  }) : createdAt = createdAt ?? DateTime.now();

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'time': time,
    'isCompleted': isCompleted,
    'category': category,
    'icon': icon,
    'createdAt': createdAt.toIso8601String(),
    'completedAt': completedAt?.toIso8601String(),
  };

  factory Task.fromJson(Map<String, dynamic> json) => Task(
    id: json['id'],
    title: json['title'],
    time: json['time'],
    isCompleted: json['isCompleted'],
    category: json['category'],
    icon: json['icon'],
    createdAt: DateTime.parse(json['createdAt']),
    completedAt: json['completedAt'] != null ? DateTime.parse(json['completedAt']) : null,
  );
}
