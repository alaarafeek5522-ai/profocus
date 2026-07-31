class SettingsModel {
  String userName;
  bool taskReminders;
  bool focusNotifications;
  bool soundEnabled;
  int pomodoroMinutes;
  int shortBreakMinutes;
  int longBreakMinutes;
  int sessionsCount;
  bool onboardingDone;

  SettingsModel({
    this.userName = 'يوسف',
    this.taskReminders = true,
    this.focusNotifications = true,
    this.soundEnabled = true,
    this.pomodoroMinutes = 25,
    this.shortBreakMinutes = 5,
    this.longBreakMinutes = 15,
    this.sessionsCount = 4,
    this.onboardingDone = false,
  });

  Map<String, dynamic> toJson() => {
    'userName': userName,
    'taskReminders': taskReminders,
    'focusNotifications': focusNotifications,
    'soundEnabled': soundEnabled,
    'pomodoroMinutes': pomodoroMinutes,
    'shortBreakMinutes': shortBreakMinutes,
    'longBreakMinutes': longBreakMinutes,
    'sessionsCount': sessionsCount,
    'onboardingDone': onboardingDone,
  };

  factory SettingsModel.fromJson(Map<String, dynamic> json) => SettingsModel(
    userName: json['userName'] ?? 'يوسف',
    taskReminders: json['taskReminders'] ?? true,
    focusNotifications: json['focusNotifications'] ?? true,
    soundEnabled: json['soundEnabled'] ?? true,
    pomodoroMinutes: json['pomodoroMinutes'] ?? 25,
    shortBreakMinutes: json['shortBreakMinutes'] ?? 5,
    longBreakMinutes: json['longBreakMinutes'] ?? 15,
    sessionsCount: json['sessionsCount'] ?? 4,
    onboardingDone: json['onboardingDone'] ?? false,
  );
}
