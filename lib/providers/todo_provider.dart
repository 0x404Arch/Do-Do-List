import 'package:do_do_list/models/todo.dart';
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

class TodoProvider extends ChangeNotifier {
  final Box<Todo> _box = Hive.box<Todo>('todos');

  List<Todo> get todos => _box.values.toList();

  // Add Todo
  void addTodo(String title) {
    final todo = Todo(title: title.trim());
    _box.add(todo);
    notifyListeners();
  }

  // Update Todo
  void updateTodo(int index, String newTitle) {
    final key = _box.keyAt(index);
    final todo = _box.get(key);

    if (todo != null) {
      todo.title = newTitle;
      _box.put(key, todo);
      notifyListeners();
    }
  }

  // Complete Todo
  void completeTodo(int index) {
    final key = _box.keyAt(index);
    final todo = _box.get(key);

    if (todo != null) {
      todo.isCompleted = !todo.isCompleted;
      _box.put(key, todo);
      _box.delete(key);
      notifyListeners();
    }
  }

  // Delete Todo
  void deleteTodo(int index) {
    final key = _box.keyAt(index);
    _box.delete(key);
    notifyListeners();
  }

  // Clear all todos
  void clearTodos() {
    _box.clear();
    notifyListeners();
  }
}
