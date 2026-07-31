import 'package:flutter/material.dart';
import '../models/task_model.dart';

class TaskProvider extends ChangeNotifier {
  final List<Task> _tasks = [];

  List<Task> get tasks => _tasks;
  List<Task> get todayTasks => _tasks;

  int get completedCount => _tasks.where((t) => t.isCompleted).length;
  int get totalCount => _tasks.length;
  double get completionRate => totalCount > 0 ? completedCount / totalCount : 0;

  void toggleTask(String id) {
    final task = _tasks.firstWhere((t) => t.id == id);
    task.isCompleted = !task.isCompleted;
    notifyListeners();
  }

  void addTask(Task task) {
    _tasks.add(task);
    notifyListeners();
  }

  void removeTask(String id) {
    _tasks.removeWhere((t) => t.id == id);
    notifyListeners();
  }

  void updateTask(String id, {String? title, String? time, String? category}) {
    final task = _tasks.firstWhere((t) => t.id == id);
    if (title != null) task.title = title;
    if (time != null) task.time = time;
    if (category != null) task.category = category;
    notifyListeners();
  }
}
