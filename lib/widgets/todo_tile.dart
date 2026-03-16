import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/todo_provider.dart';

class TodoTile extends StatefulWidget {
  final String title;
  final int index;

  const TodoTile({
    super.key,
    required this.title,
    required this.index,
  });

  @override
  State<TodoTile> createState() => _TodoTileState();
}

class _TodoTileState extends State<TodoTile> {
  late TextEditingController controller;
  bool isEditing = false;

  @override
  void initState() {
    controller = TextEditingController(text: widget.title);

    // if title empty -> start editing automatically
    if (widget.title.isEmpty) {
      isEditing = true;
    }

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.read<TodoProvider>();

    return ListTile(
      onTap: () {
        setState(() {
          isEditing = true;
        });
      },
      title: isEditing
          ? TextField(
        controller: controller,
        autofocus: true,
        onSubmitted: (value) {
          if (value.trim().isEmpty) {
            provider.deleteTodo(widget.index);
          } else {
            provider.updateTodo(widget.index, value);
          }

          setState(() {
            isEditing = false;
          });
        },
      )
          : Text(widget.title),
    );
  }
}