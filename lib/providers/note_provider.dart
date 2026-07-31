import 'package:flutter/material.dart';
import '../models/note_model.dart';

class NoteProvider extends ChangeNotifier {
  final List<Note> _notes = [];

  List<Note> get notes => _notes;
  List<Note> get starredNotes => _notes.where((n) => n.isStarred).toList();

  void toggleStar(String id) {
    final note = _notes.firstWhere((n) => n.id == id);
    note.isStarred = !note.isStarred;
    notifyListeners();
  }

  void addNote(Note note) {
    _notes.add(note);
    notifyListeners();
  }

  void removeNote(String id) {
    _notes.removeWhere((n) => n.id == id);
    notifyListeners();
  }
}
