
import '../entities/note.dart';

abstract class NoteRepository {
  // Retrieve all notes
  Future<List<Note>> getNotes();

  // Add a new note
  Future<void> addNote(Note note);

  // Update an existing note
  Future<void> updateNote(Note note);

  // Delete a note using its ID
  Future<void> deleteNote(String id);
}
