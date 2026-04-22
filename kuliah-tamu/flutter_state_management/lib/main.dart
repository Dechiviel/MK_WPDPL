import 'package:core_services/supabase/supabase_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:note/presentation/bloc/note_bloc.dart';
import 'package:note/presentation/pages/note_list_page.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'injector.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
    url: SupabaseConfig.url,
    anonKey: SupabaseConfig.anonKey,
  );
  setupInjector();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Practice Note App',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: BlocProvider<NoteBloc>(
        create: (_) => getIt<NoteBloc>(),
        child: const NoteListPage(),
      ),
    );
  }
}
