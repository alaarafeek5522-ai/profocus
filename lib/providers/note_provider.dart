import 'package:flutter/material.dart';
import '../models/note_model.dart';

class NoteProvider extends ChangeNotifier {
  final List<Note> _notes = [
    Note(id: '1', title: 'قوانين الفيزياء الأساسية', content: 'القانون الأول: الطاقة لا تفنى ولا تستحدث...', category: 'دراسة', date: '2024 مايو 28', isStarred: true),
    Note(id: '2', title: 'فكرة مشروع تطبيق', content: 'تطبيق يساعد الطلاب على تنظيم وقتهم...', category: 'مشروع', date: '2024 مايو 27', isStarred: true),
    Note(id: '3', title: 'اقتباس محفز', content: 'الفرق بين الناجح وغير الناجح هو...', category: 'أفكار', date: '2024 مايو 26'),
    Note(id: '4', title: 'ملخص درس التاريخ', content: 'الثورة الصناعية وأثرها على العالم...', category: 'دراسة', date: '2024 مايو 25', isStarred: true),
  ];

  List<Note> get notes => _notes;
  List<Note> get starredNotes => _notes.where((n) => n.isStarred).toList();

  void toggleStar(String id) {
    final note = _notes.firstWhere((n) => n.id == id);
    note.isStarred = !note.isStarred;
    notifyListeners();
  }
}
