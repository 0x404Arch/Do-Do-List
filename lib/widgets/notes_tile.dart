import 'package:flutter/material.dart';
import '../models/note.dart';

class NotesTile extends StatelessWidget {
  final Note note;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;

  const NotesTile({super.key, required this.note, this.onTap, this.onLongPress});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: onTap,
      onLongPress: onLongPress,
      child: Container(
        decoration: BoxDecoration(
          color: theme.scaffoldBackgroundColor,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: theme.dividerColor,
            width: 1,
          ),
        ),
        padding: const EdgeInsets.all(12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              note.title.isEmpty ? "Untitled" : note.title,
              style: theme.textTheme.titleLarge,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),

            const SizedBox(height: 8),

            Text(
              note.description.isEmpty ? "No description" : note.description,
              style: theme.textTheme.bodyMedium,
              maxLines: 10,
              overflow: TextOverflow.ellipsis,
            ),

            if (note.filePath != null) ...[
              const SizedBox(height: 6),
              Icon(Icons.attach_file, size: 16, color: theme.iconTheme.color),
            ],
          ],
        ),
      ),
    );
  }
}
