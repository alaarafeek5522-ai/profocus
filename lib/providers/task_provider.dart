import 'package:flutter/material.dart';
import '../models/task_model.dart';
import '../services/storage_service.dart';

class TaskProvider extends ChangeNotifier {
  List<Task> _tasks = [];
  String _searchQuery = '';
  String _filterCategory = 'الكل';

  List<Task> get tasks => _tasks;
  
  List<Task> get todayTasks {
    var filtered = _tasks;
    if (_searchQuery.isNotEmpty) {
      filtered = filtered.where((t) => 
        t.title.toLowerCase().contains(_searchQuery.toLowerCase())).toList();
    }
    if (_filterCategory != 'الكل') {
      filtered = filtered.where((t) => t.category == _filterCategory).toList();
    }
    return filtered;
  }

  List<Task> get completedTasks => _tasks.where((t) => t.isCompleted).toList();
  List<Task> get pendingTasks => _tasks.where((t) => !t.isCompleted).toList();
  int get completedCount => _tasks.where((t) => t.isCompleted).length;
  int get totalCount => _tasks.length;
  double get completionRate => totalCount > 0 ? completedCount / totalCount : 0;

  // Daily stats for chart
  Map<String, int> get weeklyStats {
    final Map<String, int> stats = {};
    final now = DateTime.now();
    for (int i = 6; i >= 0; i--) {
      final day = now.subtract(Duration(days: i));
      final dayStr = '${day.day}/${day.month}';
      stats[dayStr] = _tasks.where((t) => 
        t.isCompleted && 
        t.completedAt != null &&
        t.completedAt!.day == day.day &&
        t.completedAt!.month == day.month &&
        t.completedAt!.year == day.year
      ).length;
    }
    return stats;
  }

  Future<void> loadTasks() async {
    _tasks = await StorageService.getTasks();
    notifyListeners();
  }

  Future<void> _save() async {
    await StorageService.saveTasks(_tasks);
  }

  void toggleTask(String id) {
    final task = _tasks.firstWhere((t) => t.id == id);
    task.isCompleted = !task.isCompleted;
    task.completedAt = task.isCompleted ? DateTime.now() : null;
    _save();
    notifyListeners();
  }

  void addTask(Task task) {
    _tasks.add(task);
    _save();
    notifyListeners();
  }

  void removeTask(String id) {
    _tasks.removeWhere((t) => t.id == id);
    _save();
    notifyListeners();
  }

  void updateTask(String id, {String? title, String? time, String? category}) {
    final task = _tasks.firstWhere((t) => t.id == id);
    if (title != null) task.title = title;
    if (time != null) task.time = time;
    if (category != null) task.category = category;
    _save();
    notifyListeners();
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void setFilterCategory(String category) {
    _filterCategory = category;
    notifyListeners();
  }
}
