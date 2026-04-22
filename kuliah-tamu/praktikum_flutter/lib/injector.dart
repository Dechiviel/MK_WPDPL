import 'package:core_services/core_services.dart';
import 'package:core_ui/presentation/bloc/note_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:note/note.dart';

final getIt = GetIt.instance;
void setupInjector() {
  // Register repository and datasource
  getIt.registerLazySingleton<NoteSupabaseDatasource>(
    () => NoteSupabaseDatasource(supabase),
  );
  getIt.registerLazySingleton<NoteRepositoryImpl>(
    () => NoteRepositoryImpl(getIt<NoteSupabaseDatasource>()),
  );
  // Register usecases
  getIt.registerLazySingleton(() => GetNotes(getIt<NoteRepositoryImpl>()));
  getIt.registerLazySingleton(() => CreateNote(getIt<NoteRepositoryImpl>()));
  getIt.registerLazySingleton(() => UpdateNote(getIt<NoteRepositoryImpl>()));
  getIt.registerLazySingleton(() => DeleteNote(getIt<NoteRepositoryImpl>()));
  // Register NoteBloc factory
  getIt.registerFactory<NoteBloc>(
    () => NoteBloc(
      getNotes: getIt<GetNotes>(),
      createNote: getIt<CreateNote>(),
      updateNote: getIt<UpdateNote>(),
      deleteNote: getIt<DeleteNote>(),
    ),
  );
}
