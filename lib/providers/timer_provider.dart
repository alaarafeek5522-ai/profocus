import 'dart:async';
import 'package:flutter/material.dart';

class TimerProvider extends ChangeNotifier {
  int _seconds = 25 * 60;
  int _totalSeconds = 25 * 60;
  bool _isRunning = false;
  int _sessions = 1;
  int _totalSessions = 4;
  Timer? _timer;

  int get seconds => _seconds;
  int get totalSeconds => _totalSeconds;
  bool get isRunning => _isRunning;
  int get sessions => _sessions;
  int get totalSessions => _totalSessions;
  String get timeString {
    final m = (_seconds ~/ 60).toString().padLeft(2, '0');
    final s = (_seconds % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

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
    if (_sessions < _totalSessions) {
      _sessions++;
      _seconds = _totalSeconds;
    }
    notifyListeners();
  }

  void setDuration(int minutes) {
    _totalSeconds = minutes * 60;
    _seconds = _totalSeconds;
    notifyListeners();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
