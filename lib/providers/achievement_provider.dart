import 'package:flutter/material.dart';
import '../models/achievement_model.dart';

class AchievementProvider extends ChangeNotifier {
  final List<Achievement> _achievements = [
    Achievement(id: '1', title: 'بطل التركيز', description: 'أكمل 10 جلسات تركيز', icon: 'emoji_events', target: 10, progress: 10, isCompleted: true, reward: 'شارة ذهبية'),
    Achievement(id: '2', title: 'أسبوع متالي', description: 'أكمل جميع مهام الأسبوع', icon: 'emoji_events', target: 7, progress: 7, isCompleted: true, reward: 'شارة فضية'),
    Achievement(id: '3', title: 'قارئ نهم', description: 'اقرأ 5 ساعات', icon: 'menu_book', target: 5, progress: 3, reward: 'شارة برونزية'),
    Achievement(id: '4', title: 'سلسلة ذهبية', description: 'الزم 30 يوم متتالي', icon: 'local_fire_department', target: 30, progress: 28, reward: 'شارة نارية'),
  ];

  List<Achievement> get achievements => _achievements;
  int get completedCount => _achievements.where((a) => a.isCompleted).length;
  int get totalXP => _achievements.fold(0, (sum, a) => sum + (a.isCompleted ? 500 : a.progress * 10));

  void updateProgress(String id, int amount) {
    final ach = _achievements.firstWhere((a) => a.id == id);
    ach.progress = (ach.progress + amount).clamp(0, ach.target);
    ach.isCompleted = ach.progress >= ach.target;
    notifyListeners();
  }
}
