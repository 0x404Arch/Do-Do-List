import 'package:do_do_list/models/note.dart';
import 'package:flutter/material.dart';

class NotesProvider extends ChangeNotifier {
  final List<Note> _notes = [];

  List<Note> get notes => _notes;

  // Add Note
  void addNote(String title, String description, {String? filePath}) {
    final note = Note(title: title, description: description, filePath: filePath,);
    _notes.add(note);
    notifyListeners();
  }

  // Update Note
  void updateNote(int index, Note updatedNote) {
    _notes[index] = updatedNote;
    notifyListeners();
  }

  // Delete Note
  void deleteNote(int index) {
    _notes.removeAt(index);
    notifyListeners();
  }
}
