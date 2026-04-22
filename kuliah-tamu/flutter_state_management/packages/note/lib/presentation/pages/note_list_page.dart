import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

import '../bloc/note_bloc.dart';
import '../widgets/note_card.dart';
import 'create_note_page.dart';

class NoteListPage extends StatefulWidget {
  const NoteListPage({super.key});

  @override
  State<NoteListPage> createState() => _NoteListPageState();
}

class _NoteListPageState extends State<NoteListPage> {
  @override
  void initState() {
    super.initState();
    // Delay dispatch until first frame so provider context is fully available.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      context.read<NoteBloc>().add(GetNotesEvent());
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NoteBloc, NoteState>(
      builder: (context, state) {
        Widget buildScaffold({required Widget body}) {
          return Scaffold(
            backgroundColor: const Color(0xFF181818),
            appBar: AppBar(
              backgroundColor: const Color(0xFF181818),
              elevation: 0,
              title: const Text(
                'Notes',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 28,
                ),
              ),
              centerTitle: false,
            ),
            body: body,
            floatingActionButton: FloatingActionButton(
              backgroundColor: Colors.black,
              onPressed: () async {
                final noteBloc = context.read<NoteBloc>();
                await Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => BlocProvider<NoteBloc>.value(
                      value: noteBloc,
                      child: const CreateNotePage(),
                    ),
                  ),
                );
                // Refresh notes after returning from create page
                noteBloc.add(GetNotesEvent());
              },
              child: const Icon(Icons.add, color: Colors.white),
            ),
          );
        }

        if (state is NoteLoading) {
          return buildScaffold(
            body: const Center(
              child: CircularProgressIndicator(color: Colors.white),
            ),
          );
        } else if (state is NoteLoaded) {
          return buildScaffold(
            body: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: MasonryGridView.count(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                itemCount: state.notes.length,
                itemBuilder: (context, index) =>
                    NoteCard(note: state.notes[index], index: index),
              ),
            ),
          );
        } else if (state is NoteError) {
          return buildScaffold(
            body: Center(
              child: Text(
                'Error: ${state.message}',
                style: const TextStyle(color: Colors.white),
              ),
            ),
          );
        }
        return buildScaffold(
          body: const Center(
            child: Text(
              'No notes found.',
              style: TextStyle(color: Colors.white),
            ),
          ),
        );
      },
    );
  }
}
