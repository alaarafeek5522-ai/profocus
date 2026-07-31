class Achievement {
  final String id;
  final String title;
  final String description;
  final String icon;
  final int target;
  int progress;
  bool isCompleted;
  final String reward;

  Achievement({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
    required this.target,
    this.progress = 0,
    this.isCompleted = false,
    required this.reward,
  });
}
