import 'package:do_do_list/providers/notes_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:provider/provider.dart';

import '../models/note.dart';
import '../widgets/notes_dialog.dart';
import '../widgets/notes_tile.dart';

class NotesScreen extends StatelessWidget {
  const NotesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final notesProvider = context.watch<NotesProvider>();

    return Scaffold(
      body: MasonryGridView.count(
        padding: const EdgeInsets.all(12),
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        itemCount: notesProvider.notes.length,
        itemBuilder: (context, index) {
          final note = notesProvider.notes[index];

          return NotesTile(
            note: note,

            onTap: () async {
              final result = await showDialog(
                context: context,
                builder: (_) => NotesDialog(
                  initialTitle: note.title,
                  initialDescription: note.description,
                  initialFilePath: note.filePath,
                ),
              );

              if (result != null) {
                notesProvider.updateNote(
                  index,
                  Note(
                    title: result["title"],
                    description: result["description"],
                    filePath: result["filePath"],
                  ),
                );
              }
            },

            onLongPress: () async {
              final confirm = await showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text("Delete note?"),
                  content: const Text("This action cannot be undone."),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context, false),
                      child: const Text("Cancel"),
                    ),
                    TextButton(
                      onPressed: () => Navigator.pop(context, true),
                      child: const Text("Delete"),
                    ),
                  ],
                ),
              );

              if (confirm == true) {
                notesProvider.deleteNote(index);
              }
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final result = await showDialog(
            context: context,
            builder: (_) => const NotesDialog(),
          );

          if (result != null) {
            notesProvider.addNote(
              result["title"],
              result["description"],
              filePath: result["filePath"],
            );
          }
        },
        shape: const CircleBorder(),
        child: const Icon(Icons.add),
      ),
    );
  }
}
