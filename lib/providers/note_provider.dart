import 'package:flutter/material.dart';
import '../models/note_model.dart';
import '../services/storage_service.dart';

class NoteProvider extends ChangeNotifier {
  List<Note> _notes = [];
  String _searchQuery = '';

  List<Note> get notes {
    if (_searchQuery.isEmpty) return _notes;
    return _notes.where((n) => 
      n.title.toLowerCase().contains(_searchQuery.toLowerCase()) ||
      n.content.toLowerCase().contains(_searchQuery.toLowerCase())
    ).toList();
  }

  List<Note> get starredNotes => _notes.where((n) => n.isStarred).toList();

  Future<void> loadNotes() async {
    _notes = await StorageService.getNotes();
    notifyListeners();
  }

  Future<void> _save() async {
    await StorageService.saveNotes(_notes);
  }

  void toggleStar(String id) {
    final note = _notes.firstWhere((n) => n.id == id);
    note.isStarred = !note.isStarred;
    _save();
    notifyListeners();
  }

  void addNote(Note note) {
    _notes.add(note);
    _save();
    notifyListeners();
  }

  void removeNote(String id) {
    _notes.removeWhere((n) => n.id == id);
    _save();
    notifyListeners();
  }

  void updateNote(String id, {String? title, String? content, String? category}) {
    final note = _notes.firstWhere((n) => n.id == id);
    if (title != null) note.title = title;
    if (content != null) note.content = content;
    if (category != null) note.category = category;
    note.updatedAt = DateTime.now();
    _save();
    notifyListeners();
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }
}
