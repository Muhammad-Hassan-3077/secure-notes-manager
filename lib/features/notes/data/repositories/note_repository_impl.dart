
import '../../domain/entities/note.dart';
import '../../domain/repositories/note_repository.dart';
import '../datasources/notes_local_datasource.dart';
import '../models/note_model.dart';

class NoteRepositoryImpl implements NoteRepository {
  final NotesLocalDataSource localDataSource;

  NoteRepositoryImpl(this.localDataSource);

  // Retrieve all notes
  @override
  Future<List<Note>> getNotes() async {
    final noteModels = await localDataSource.getNotes();

    return noteModels.map((model) => model.toEntity()).toList();
  }

  // Add a new note
  @override
  Future<void> addNote(Note note) async {
    final noteModel = NoteModel.fromEntity(note);

    await localDataSource.addNote(noteModel);
  }

  // Update an existing note
  @override
  Future<void> updateNote(Note note) async {
    final noteModel = NoteModel.fromEntity(note);

    await localDataSource.updateNote(noteModel);
  }

  // Delete a note
  @override
  Future<void> deleteNote(String id) async {
    await localDataSource.deleteNote(id);
  }
}
