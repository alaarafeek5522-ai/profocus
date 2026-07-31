class Achievement {
  final String id;
  final String title;
  final String description;
  final String icon;
  final int target;
  int progress;
  bool isCompleted;
  final String reward;
  DateTime? completedAt;

  Achievement({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
    required this.target,
    this.progress = 0,
    this.isCompleted = false,
    required this.reward,
    this.completedAt,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'description': description,
    'icon': icon,
    'target': target,
    'progress': progress,
    'isCompleted': isCompleted,
    'reward': reward,
    'completedAt': completedAt?.toIso8601String(),
  };

  factory Achievement.fromJson(Map<String, dynamic> json) => Achievement(
    id: json['id'],
    title: json['title'],
    description: json['description'],
    icon: json['icon'],
    target: json['target'],
    progress: json['progress'],
    isCompleted: json['isCompleted'],
    reward: json['reward'],
    completedAt: json['completedAt'] != null ? DateTime.parse(json['completedAt']) : null,
  );
}
