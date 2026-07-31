import 'dart:async';
import 'package:flutter/material.dart';

enum TimerMode { focus, shortBreak, longBreak }

class TimerProvider extends ChangeNotifier {
  int _seconds = 25 * 60;
  int _totalSeconds = 25 * 60;
  bool _isRunning = false;
  int _sessions = 1;
  int _totalSessions = 4;
  int _completedSessions = 0;
  TimerMode _mode = TimerMode.focus;
  Timer? _timer;

  int get seconds => _seconds;
  int get totalSeconds => _totalSeconds;
  bool get isRunning => _isRunning;
  int get sessions => _sessions;
  int get totalSessions => _totalSessions;
  int get completedSessions => _completedSessions;
  TimerMode get mode => _mode;

  String get timeString {
    final m = (_seconds ~/ 60).toString().padLeft(2, '0');
    final s = (_seconds % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  String get modeLabel {
    switch (_mode) {
      case TimerMode.focus:
        return 'تركيز';
      case TimerMode.shortBreak:
        return 'راحة قصيرة';
      case TimerMode.longBreak:
        return 'راحة طويلة';
    }
  }

  Color get modeColor {
    switch (_mode) {
      case TimerMode.focus:
        return const Color(0xFF7C3AED);
      case TimerMode.shortBreak:
        return const Color(0xFF22C55E);
      case TimerMode.longBreak:
        return const Color(0xFF06B6D4);
    }
  }

  double get progress => _totalSeconds > 0 ? _seconds / _totalSeconds : 0.0;

  void start() {
    if (_isRunning) return;
    _isRunning = true;
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (_seconds > 0) {
        _seconds--;
        notifyListeners();
      } else {
        _completeSession();
      }
    });
    notifyListeners();
  }

  void pause() {
    _timer?.cancel();
    _isRunning = false;
    notifyListeners();
  }

  void reset() {
    _timer?.cancel();
    _isRunning = false;
    _seconds = _totalSeconds;
    notifyListeners();
  }

  void _completeSession() {
    _timer?.cancel();
    _isRunning = false;
    
    if (_mode == TimerMode.focus) {
      _completedSessions++;
      if (_completedSessions % _totalSessions == 0) {
        _mode = TimerMode.longBreak;
        _totalSeconds = 15 * 60;
      } else {
        _mode = TimerMode.shortBreak;
        _totalSeconds = 5 * 60;
      }
    } else {
      _mode = TimerMode.focus;
      _totalSeconds = 25 * 60;
      _sessions++;
    }
    _seconds = _totalSeconds;
    notifyListeners();
  }

  void setDuration(int minutes) {
    _totalSeconds = minutes * 60;
    _seconds = _totalSeconds;
    notifyListeners();
  }

  void setMode(TimerMode mode, int minutes) {
    _timer?.cancel();
    _isRunning = false;
    _mode = mode;
    _totalSeconds = minutes * 60;
    _seconds = _totalSeconds;
    notifyListeners();
  }

  void skipBreak() {
    _mode = TimerMode.focus;
    _totalSeconds = 25 * 60;
    _seconds = _totalSeconds;
    notifyListeners();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
