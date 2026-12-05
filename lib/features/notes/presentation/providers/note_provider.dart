
import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';

import '../../domain/entities/note.dart';
import '../../domain/repositories/note_repository.dart';

class NoteProvider extends ChangeNotifier {
  final NoteRepository repository;
  final Uuid _uuid = const Uuid();

  NoteProvider({required this.repository});

  List<Note> _notes = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<Note> get notes => List.unmodifiable(_notes);
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  /// Load all saved notes.
  Future<void> loadNotes() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _notes = await repository.getNotes();
    } catch (e) {
      _errorMessage = 'Failed to load notes: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Create a new note.
  Future<void> addNote({
    required String title,
    required String content,
  }) async {
    final now = DateTime.now();

    final note = Note(
      id: _uuid.v4(),
      title: title.trim(),
      content: content.trim(),
      createdAt: now,
      updatedAt: now,
    );

    await repository.addNote(note);
    _notes = [note, ..._notes];
    _errorMessage = null;
    notifyListeners();
  }

  /// Update an existing note.
  Future<void> updateNote(Note note) async {
    final updatedNote = note.copyWith(
      updatedAt: DateTime.now(),
    );

    await repository.updateNote(updatedNote);

    _notes = _notes.map((existingNote) {
      return existingNote.id == updatedNote.id
          ? updatedNote
          : existingNote;
    }).toList();

    _errorMessage = null;
    notifyListeners();
  }

  /// Delete a note using its ID.
  Future<void> deleteNote(String id) async {
    await repository.deleteNote(id);

    _notes.removeWhere((note) => note.id == id);
    _errorMessage = null;
    notifyListeners();
  }
}
