import 'package:flutter/material.dart';
import '../models/study_note_model.dart';
import '../services/storage_service.dart';

class StudyNoteProvider extends ChangeNotifier {
  List<StudyNote> _notes = [];
  String _searchQuery = '';

  List<StudyNote> get notes {
    if (_searchQuery.isEmpty) return _notes;
    return _notes.where((n) => 
      n.title.toLowerCase().contains(_searchQuery.toLowerCase()) ||
      n.content.toLowerCase().contains(_searchQuery.toLowerCase())
    ).toList();
  }

  Future<void> loadNotes() async {
    _notes = await StorageService.getStudyNotes();
    notifyListeners();
  }

  Future<void> _save() async {
    await StorageService.saveStudyNotes(_notes);
  }

  void addNote(StudyNote note) {
    _notes.add(note);
    _save();
    notifyListeners();
  }

  void updateNote(String id, {String? title, String? content, String? color, String? icon}) {
    final note = _notes.firstWhere((n) => n.id == id);
    if (title != null) note.title = title;
    if (content != null) note.content = content;
    if (color != null) note.color = color;
    if (icon != null) note.icon = icon;
    note.updatedAt = DateTime.now();
    _save();
    notifyListeners();
  }

  void removeNote(String id) {
    _notes.removeWhere((n) => n.id == id);
    _save();
    notifyListeners();
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }
}
