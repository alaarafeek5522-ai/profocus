import 'package:flutter/material.dart';
import '../models/achievement_model.dart';

class AchievementProvider extends ChangeNotifier {
  final List<Achievement> _achievements = [];

  List<Achievement> get achievements => _achievements;
  int get completedCount => _achievements.where((a) => a.isCompleted).length;
  int get totalXP => _achievements.fold(0, (sum, a) => sum + (a.isCompleted ? 500 : a.progress * 10));

  void addAchievement(Achievement achievement) {
    _achievements.add(achievement);
    notifyListeners();
  }

  void updateProgress(String id, int amount) {
    final ach = _achievements.firstWhere((a) => a.id == id);
    ach.progress = (ach.progress + amount).clamp(0, ach.target);
    ach.isCompleted = ach.progress >= ach.target;
    notifyListeners();
  }

  void removeAchievement(String id) {
    _achievements.removeWhere((a) => a.id == id);
    notifyListeners();
  }
}
