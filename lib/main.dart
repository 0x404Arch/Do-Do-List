import 'package:do_do_list/providers/bottom_nav_provider.dart';
import 'package:do_do_list/providers/notes_provider.dart';
import 'package:do_do_list/providers/theme_provider.dart';
import 'package:do_do_list/providers/todo_provider.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';

import 'app.dart';
import 'models/todo.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();

  // Register the generated adapter
  Hive.registerAdapter(TodoAdapter());

  // Open a typed box for Todo objects
  await Hive.openBox<Todo>('todos');

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => BottomNavProvider()),
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => TodoProvider()),
        ChangeNotifierProvider(create: (_) => NotesProvider()),
      ],
      child: const MyApp(),
    ),
  );
}
