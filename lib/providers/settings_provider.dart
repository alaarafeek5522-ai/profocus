import 'package:flutter/material.dart';
import '../models/settings_model.dart';
import '../services/storage_service.dart';

class SettingsProvider extends ChangeNotifier {
  SettingsModel _settings = SettingsModel();
  
  SettingsModel get settings => _settings;
  String get userName => _settings.userName;
  bool get taskReminders => _settings.taskReminders;
  bool get focusNotifications => _settings.focusNotifications;
  bool get soundEnabled => _settings.soundEnabled;
  int get pomodoroMinutes => _settings.pomodoroMinutes;
  int get shortBreakMinutes => _settings.shortBreakMinutes;
  int get longBreakMinutes => _settings.longBreakMinutes;
  int get sessionsCount => _settings.sessionsCount;
  bool get onboardingDone => _settings.onboardingDone;

  Future<void> loadSettings() async {
    _settings = await StorageService.getSettings();
    notifyListeners();
  }

  Future<void> saveSettings() async {
    await StorageService.saveSettings(_settings);
    notifyListeners();
  }

  void setUserName(String name) {
    _settings.userName = name;
    saveSettings();
  }

  void setTaskReminders(bool value) {
    _settings.taskReminders = value;
    saveSettings();
  }

  void setFocusNotifications(bool value) {
    _settings.focusNotifications = value;
    saveSettings();
  }

  void setSoundEnabled(bool value) {
    _settings.soundEnabled = value;
    saveSettings();
  }

  void setPomodoroMinutes(int minutes) {
    _settings.pomodoroMinutes = minutes;
    saveSettings();
  }

  void setShortBreakMinutes(int minutes) {
    _settings.shortBreakMinutes = minutes;
    saveSettings();
  }

  void setLongBreakMinutes(int minutes) {
    _settings.longBreakMinutes = minutes;
    saveSettings();
  }

  void setSessionsCount(int count) {
    _settings.sessionsCount = count;
    saveSettings();
  }

  void setOnboardingDone(bool done) {
    _settings.onboardingDone = done;
    saveSettings();
  }
}
