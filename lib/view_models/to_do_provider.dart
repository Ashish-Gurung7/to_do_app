import 'package:flutter/material.dart';
import 'package:todo_app/models/to_do_model.dart';

class ToDoProvider with ChangeNotifier {
  String? snackMessage;
  Color? snackColor;

  final TextEditingController todoController = TextEditingController();
  
  bool isEditing = false;
  int _editingIndex = -1;

  List<ToDoModel> todos = [];

  void clearSnack() {
    snackMessage = null;
    snackColor = null;
    notifyListeners();
  }

  void _setSnack(String msg, Color color) {
    snackMessage = msg;
    snackColor = color;
    // We don't call notifyListeners here because snack message triggers UI reaction directly in the build method, 
    // wait, actually home.dart reads `todoProvider.snackMessage` and calls `clearSnack()`.
    // It's checked during `builder:`. So we must call `notifyListeners` to trigger a rebuild which then triggers the post frame callback.
    notifyListeners();
  }

  void submit() {
    final text = todoController.text.trim();
    if (text.isEmpty) {
      _setSnack("Empty data", Colors.red);
      return;
    }

    if (isEditing) {
      todos[_editingIndex].title = text;
      isEditing = false;
      _editingIndex = -1;
      _setSnack("Updated successfully", Colors.green);
    } else {
      todos.add(ToDoModel(text));
      _setSnack("Added successfully", Colors.green);
    }
    
    todoController.clear();
    notifyListeners();
  }

  void startEdit(int index) {
    isEditing = true;
    _editingIndex = index;
    todoController.text = todos[index].title;
    notifyListeners();
  }

  void removeTodo(int index) {
    todos.removeAt(index);
    _setSnack("Removed successfully", Colors.red);
    notifyListeners();
  }
}
