
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'services/database/database_service.dart';
import 'features/notes/data/datasources/notes_local_datasource.dart';
import 'features/notes/data/repositories/note_repository_impl.dart';
import 'features/notes/presentation/providers/note_provider.dart';
import 'features/notes/presentation/screens/home_screen.dart';

import 'core/theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize the encrypted local database.
  final notesBox = await DatabaseService.initialize();

  // Initialize the data layer.
  final localDataSource = NotesLocalDataSource(notesBox);
  final repository = NoteRepositoryImpl(localDataSource);

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => NoteProvider(
            repository: repository,
          ),
        ),
      ],
      child: const SecureNotesApp(),
    ),
  );
}

class SecureNotesApp extends StatelessWidget {
  const SecureNotesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Secure Notes Manager',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const HomeScreen(),
    );
  }
}
