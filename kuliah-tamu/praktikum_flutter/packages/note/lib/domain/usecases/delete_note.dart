import '../entities/note.dart';
import '../repositories/note_repository.dart';

class DeleteNote {
  final NoteRepository repository;
  DeleteNote(this.repository);
  Future<void> call(Note note) {
    return repository.deleteNote(note.id);
  }
}
