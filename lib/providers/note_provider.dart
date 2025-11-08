import 'package:flutter/foundation.dart';
import '../models/note.dart';
import '../utils/sample_notes.dart';

class NoteProvider extends ChangeNotifier {
  final List<Note> _notes = List.from(sampleNotes);

  List<Note> get notes => List.unmodifiable(_notes);

  void addNote(String title, String content) {
    final note = Note(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title,
      content: content,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
    _notes.insert(0, note); // mới nhất lên trên
    notifyListeners();
  }

  void updateNote(String id, String title, String content) {
    final idx = _notes.indexWhere((n) => n.id == id);
    if (idx != -1) {
      _notes[idx].title = title;
      _notes[idx].content = content;
      _notes[idx].updatedAt = DateTime.now();
      notifyListeners();
    }
  }

  void deleteNote(String id) {
    _notes.removeWhere((n) => n.id == id);
    notifyListeners();
  }

  Note? getById(String id) {
    try {
      return _notes.firstWhere((n) => n.id == id);
    } catch (_) {
      return null;
    }
  }

  List<Note> search(String query) {
    final q = query.toLowerCase();
    if (q.isEmpty) return notes;
    return _notes
        .where((n) =>
            n.title.toLowerCase().contains(q) ||
            n.content.toLowerCase().contains(q))
        .toList();
  }
}