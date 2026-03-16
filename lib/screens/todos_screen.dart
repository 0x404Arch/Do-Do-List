import 'package:do_do_list/widgets/todo_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:provider/provider.dart';

import '../providers/todo_provider.dart';

class TodosScreen extends StatelessWidget {
  const TodosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final todoProvider = Provider.of<TodoProvider>(context);

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: ListView.separated(
          itemCount: todoProvider.todos.length,
          itemBuilder: (context, index) {
            final todo = todoProvider.todos[index];

            return Slidable(
              key: ValueKey(index),
              startActionPane: ActionPane(
                motion: const DrawerMotion(),
                children: [
                  SlidableAction(
                    onPressed: (context) {
                      todoProvider.completeTodo(index);
                    },
                    backgroundColor: Color(0xffdaffcb),
                    foregroundColor: Color(0xff298f0a),
                    icon: Icons.check_outlined,
                    label: "Complete",
                    borderRadius: BorderRadius.circular(8),
                  ),
                ],
              ),

              // RIGHT SIDE (Swipe Left → Delete)
              endActionPane: ActionPane(
                motion: const DrawerMotion(),
                children: [
                  SlidableAction(
                    onPressed: (context) {
                      todoProvider.deleteTodo(index);
                    },
                    backgroundColor: Color(0xffffcbcb),
                    foregroundColor: Color(0xffe62121),
                    icon: Icons.delete,
                    label: "Delete",
                    borderRadius: BorderRadius.circular(8),
                  ),
                ],
              ),
              child: TodoTile(title: todo.title, index: index),
            );
          },
          separatorBuilder: (context, index) => const SizedBox(height: 4),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          todoProvider.addTodo("");
        },
        shape: CircleBorder(),
        child: const Icon(Icons.add),
      ),
    );
  }
}
