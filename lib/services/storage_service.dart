import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/task_model.dart';

class StorageService {
  static const String _tasksKey = 'tasks';
  static const String _notesKey = 'notes';
  static const String _achievementsKey = 'achievements';
  static const String _settingsKey = 'settings';

  static Future<SharedPreferences> get _prefs async =>
      await SharedPreferences.getInstance();

  // Tasks
  static Future<List<Task>> getTasks() async {
    final prefs = await _prefs;
    final String? tasksJson = prefs.getString(_tasksKey);
    if (tasksJson == null) return [];
    final List<dynamic> decoded = jsonDecode(tasksJson);
    return decoded.map((e) => Task.fromJson(e)).toList();
  }

  static Future<void> saveTasks(List<Task> tasks) async {
    final prefs = await _prefs;
    final String encoded = jsonEncode(tasks.map((t) => t.toJson()).toList());
    await prefs.setString(_tasksKey, encoded);
  }

  // Settings
  static Future<Map<String, dynamic>> getSettings() async {
    final prefs = await _prefs;
    final String? settingsJson = prefs.getString(_settingsKey);
    if (settingsJson == null) return {};
    return jsonDecode(settingsJson);
  }

  static Future<void> saveSettings(Map<String, dynamic> settings) async {
    final prefs = await _prefs;
    await prefs.setString(_settingsKey, jsonEncode(settings));
  }

  // Clear all
  static Future<void> clearAll() async {
    final prefs = await _prefs;
    await prefs.clear();
  }
}
