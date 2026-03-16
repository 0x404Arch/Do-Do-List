import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:link_preview_generator/link_preview_generator.dart';

class NotesDialog extends StatefulWidget {
  final String? initialTitle;
  final String? initialDescription;
  final String? initialFilePath;

  const NotesDialog({
    super.key,
    this.initialTitle,
    this.initialDescription,
    this.initialFilePath,
  });

  @override
  State<NotesDialog> createState() => _NotesDialogState();
}

class _NotesDialogState extends State<NotesDialog> {
  final titleController = TextEditingController();
  final descriptionController = TextEditingController();

  String? filePath;
  String? detectedUrl;

  @override
  void initState() {
    super.initState();

    titleController.text = widget.initialTitle ?? "";
    descriptionController.text = widget.initialDescription ?? "";
    filePath = widget.initialFilePath;

    detectUrl(descriptionController.text);
  }

  bool isValidUrl(String text) {
    final uri = Uri.tryParse(text);
    return uri != null && uri.hasScheme;
  }

  void detectUrl(String text) {
    final words = text.split(" ");

    for (var word in words) {
      if (isValidUrl(word)) {
        setState(() {
          detectedUrl = word;
        });
        return;
      }
    }

    setState(() {
      detectedUrl = null;
    });
  }

  Future<void> pickFile() async {
    final result = await FilePicker.platform.pickFiles();

    if (result != null) {
      setState(() {
        filePath = result.files.single.path;
      });
    }
  }

  void saveNote() {
    Navigator.pop(context, {
      "title": titleController.text,
      "description": descriptionController.text,
      "filePath": filePath,
      "url": detectedUrl,
    });
  }

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Dialog(
      insetPadding: const EdgeInsets.all(16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Container(
        color: theme.scaffoldBackgroundColor,
        padding: const EdgeInsets.all(16),
        constraints: const BoxConstraints(maxHeight: 500),
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// Title
                    TextField(
                      controller: titleController,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                      ),
                      decoration: const InputDecoration(
                        hintText: "Title",
                        border: InputBorder.none,
                      ),
                    ),

                    /// Description
                    TextField(
                      controller: descriptionController,
                      maxLines: null,
                      onChanged: detectUrl,
                      decoration: const InputDecoration(
                        hintText: "Take a note...",
                        border: InputBorder.none,
                      ),
                    ),

                    const SizedBox(height: 12),

                    /// URL Preview
                    if (detectedUrl != null)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: LinkPreviewGenerator(
                          link: detectedUrl!,
                          showGraphic: true,
                        ),
                      ),

                    /// File Attachment
                    if (filePath != null)
                      Chip(
                        avatar: const Icon(Icons.attach_file),
                        label: Text(filePath!.split('/').last),
                        deleteIcon: const Icon(Icons.close),
                        onDeleted: () {
                          setState(() {
                            filePath = null;
                          });
                        },
                      ),
                  ],
                ),
              ),
            ),

            const Divider(),

            /// Bottom Actions
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                /// Attach file
                IconButton(
                  icon: const Icon(Icons.attach_file),
                  onPressed: pickFile,
                ),

                Row(
                  children: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text("Close"),
                    ),

                    const SizedBox(width: 8),

                    TextButton(
                      onPressed: saveNote,
                      child: const Text("Save"),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}