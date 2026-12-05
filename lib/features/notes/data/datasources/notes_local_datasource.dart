
import 'package:hive/hive.dart';

import '../models/note_model.dart';

class NotesLocalDataSource {
  final Box<dynamic> notesBox;

  NotesLocalDataSource(this.notesBox);

  // Retrieve all notes
  Future<List<NoteModel>> getNotes() async {
    return notesBox.values
        .map((note) => NoteModel.fromMap(
      Map<dynamic, dynamic>.from(note as Map),
    ))
        .toList();
  }

  // Add a new note
  Future<void> addNote(NoteModel note) async {
    await notesBox.put(note.id, note.toMap());
  }

  // Update an existing note
  Future<void> updateNote(NoteModel note) async {
    await notesBox.put(note.id, note.toMap());
  }

  // Delete a note
  Future<void> deleteNote(String id) async {
    await notesBox.delete(id);
  }

  // Delete all notes
  Future<void> clearNotes() async {
    await notesBox.clear();
  }
}
