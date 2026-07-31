import 'package:flutter/material.dart';
import '../models/task_model.dart';

class TaskProvider extends ChangeNotifier {
  final List<Task> _tasks = [
    Task(id: '1', title: 'مراجعة الرياضيات', time: 'ص 11:00 - ص 10:00', isCompleted: true, category: 'دراسة', icon: 'calculate'),
    Task(id: '2', title: 'حل تمارين الفيزياء', time: 'م 01:30 - م 01:30', isCompleted: true, category: 'دراسة', icon: 'science'),
    Task(id: '3', title: 'قراءة الفصل الثالث', time: 'م 05:00 - م 06:00', isCompleted: false, category: 'قراءة', icon: 'menu_book'),
    Task(id: '4', title: 'ملخص درس التاريخ', time: 'م 08:00 - م 08:45', isCompleted: false, category: 'دراسة', icon: 'history'),
  ];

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
}
