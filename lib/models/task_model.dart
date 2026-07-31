class Task {
  final String id;
  String title;
  String time;
  bool isCompleted;
  String category;
  String icon;

  Task({
    required this.id,
    required this.title,
    required this.time,
    this.isCompleted = false,
    this.category = 'دراسة',
    this.icon = 'school',
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'time': time,
    'isCompleted': isCompleted,
    'category': category,
    'icon': icon,
  };

  factory Task.fromJson(Map<String, dynamic> json) => Task(
    id: json['id'],
    title: json['title'],
    time: json['time'],
    isCompleted: json['isCompleted'],
    category: json['category'],
    icon: json['icon'],
  );
}
