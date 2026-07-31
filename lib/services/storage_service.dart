import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/task_model.dart';
import '../models/note_model.dart';
import '../models/achievement_model.dart';
import '../models/settings_model.dart';
import '../models/study_note_model.dart';

class StorageService {
  static const String _tasksKey = 'profocus_tasks';
  static const String _notesKey = 'profocus_notes';
  static const String _achievementsKey = 'profocus_achievements';
  static const String _settingsKey = 'profocus_settings';
  static const String _studyNotesKey = 'profocus_study_notes';

  static SharedPreferences? _prefs;
  
  static Future<SharedPreferences> get _instance async {
    _prefs ??= await SharedPreferences.getInstance();
    return _prefs!;
  }

  // ========== TASKS ==========
  static Future<List<Task>> getTasks() async {
    final prefs = await _instance;
    final String? jsonStr = prefs.getString(_tasksKey);
    if (jsonStr == null || jsonStr.isEmpty) return [];
    final List<dynamic> decoded = jsonDecode(jsonStr);
    return decoded.map((e) => Task.fromJson(e)).toList();
  }

  static Future<void> saveTasks(List<Task> tasks) async {
    final prefs = await _instance;
    final String encoded = jsonEncode(tasks.map((t) => t.toJson()).toList());
    await prefs.setString(_tasksKey, encoded);
  }

  // ========== NOTES ==========
  static Future<List<Note>> getNotes() async {
    final prefs = await _instance;
    final String? jsonStr = prefs.getString(_notesKey);
    if (jsonStr == null || jsonStr.isEmpty) return [];
    final List<dynamic> decoded = jsonDecode(jsonStr);
    return decoded.map((e) => Note.fromJson(e)).toList();
  }

  static Future<void> saveNotes(List<Note> notes) async {
    final prefs = await _instance;
    final String encoded = jsonEncode(notes.map((n) => n.toJson()).toList());
    await prefs.setString(_notesKey, encoded);
  }

  // ========== STUDY NOTES ==========
  static Future<List<StudyNote>> getStudyNotes() async {
    final prefs = await _instance;
    final String? jsonStr = prefs.getString(_studyNotesKey);
    if (jsonStr == null || jsonStr.isEmpty) return [];
    final List<dynamic> decoded = jsonDecode(jsonStr);
    return decoded.map((e) => StudyNote.fromJson(e)).toList();
  }

  static Future<void> saveStudyNotes(List<StudyNote> notes) async {
    final prefs = await _instance;
    final String encoded = jsonEncode(notes.map((n) => n.toJson()).toList());
    await prefs.setString(_studyNotesKey, encoded);
  }

  // ========== ACHIEVEMENTS ==========
  static Future<List<Achievement>> getAchievements() async {
    final prefs = await _instance;
    final String? jsonStr = prefs.getString(_achievementsKey);
    if (jsonStr == null || jsonStr.isEmpty) return [];
    final List<dynamic> decoded = jsonDecode(jsonStr);
    return decoded.map((e) => Achievement.fromJson(e)).toList();
  }

  static Future<void> saveAchievements(List<Achievement> achievements) async {
    final prefs = await _instance;
    final String encoded = jsonEncode(achievements.map((a) => a.toJson()).toList());
    await prefs.setString(_achievementsKey, encoded);
  }

  // ========== SETTINGS ==========
  static Future<SettingsModel> getSettings() async {
    final prefs = await _instance;
    final String? jsonStr = prefs.getString(_settingsKey);
    if (jsonStr == null || jsonStr.isEmpty) return SettingsModel();
    return SettingsModel.fromJson(jsonDecode(jsonStr));
  }

  static Future<void> saveSettings(SettingsModel settings) async {
    final prefs = await _instance;
    await prefs.setString(_settingsKey, jsonEncode(settings.toJson()));
  }

  // ========== CLEAR ALL ==========
  static Future<void> clearAll() async {
    final prefs = await _instance;
    await prefs.remove(_tasksKey);
    await prefs.remove(_notesKey);
    await prefs.remove(_studyNotesKey);
    await prefs.remove(_achievementsKey);
    await prefs.remove(_settingsKey);
  }
}
