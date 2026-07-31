import 'package:flutter/material.dart';
import '../models/achievement_model.dart';
import '../services/storage_service.dart';

class AchievementProvider extends ChangeNotifier {
  List<Achievement> _achievements = [];

  List<Achievement> get achievements => _achievements;
  int get completedCount => _achievements.where((a) => a.isCompleted).length;
  int get totalXP => _achievements.fold(0, (sum, a) => 
    sum + (a.isCompleted ? 500 : a.progress * 10));

  Future<void> loadAchievements() async {
    _achievements = await StorageService.getAchievements();
    if (_achievements.isEmpty) {
      _initDefaultAchievements();
    }
    notifyListeners();
  }

  void _initDefaultAchievements() {
    _achievements = [
      Achievement(
        id: 'first_task',
        title: 'البداية',
        description: 'أكمل أول مهمة',
        icon: 'emoji_events',
        target: 1,
        reward: '🥉 برونزية',
      ),
      Achievement(
        id: 'task_master',
        title: 'سيد المهام',
        description: 'أكمل 10 مهام',
        icon: 'local_fire_department',
        target: 10,
        reward: '🥈 فضية',
      ),
      Achievement(
        id: 'focus_warrior',
        title: 'محارب التركيز',
        description: 'أكمل 5 جلسات تركيز',
        icon: 'timer',
        target: 5,
        reward: '🥇 ذهبية',
      ),
      Achievement(
        id: 'note_taker',
        title: 'الكاتب الملهم',
        description: 'أضف 5 ملاحظات',
        icon: 'menu_book',
        target: 5,
        reward: '📓 دفتر',
      ),
      Achievement(
        id: 'streak_3',
        title: 'الثبات',
        description: 'أكمل مهام 3 أيام متتالية',
        icon: 'local_fire_department',
        target: 3,
        reward: '🔥 شعلة',
      ),
      Achievement(
        id: 'perfectionist',
        title: 'المثالي',
        description: 'أكمل كل مهام يوم كامل',
        icon: 'star',
        target: 1,
        reward: '💎 جوهرة',
      ),
    ];
    _save();
  }

  Future<void> _save() async {
    await StorageService.saveAchievements(_achievements);
  }

  void addAchievement(Achievement achievement) {
    _achievements.add(achievement);
    _save();
    notifyListeners();
  }

  void updateProgress(String id, int amount) {
    final ach = _achievements.firstWhere((a) => a.id == id);
    ach.progress = (ach.progress + amount).clamp(0, ach.target);
    if (ach.progress >= ach.target && !ach.isCompleted) {
      ach.isCompleted = true;
      ach.completedAt = DateTime.now();
    }
    _save();
    notifyListeners();
  }

  void checkTaskAchievement(int completedTasks) {
    updateProgress('first_task', completedTasks >= 1 ? 1 : 0);
    updateProgress('task_master', completedTasks);
  }

  void checkFocusAchievement(int completedSessions) {
    updateProgress('focus_warrior', completedSessions);
  }

  void checkNoteAchievement(int noteCount) {
    updateProgress('note_taker', noteCount);
  }

  void removeAchievement(String id) {
    _achievements.removeWhere((a) => a.id == id);
    _save();
    notifyListeners();
  }
}
