// lib/screens/home.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo_app/view_models/to_do_provider.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  void _showSnack(BuildContext context, String msg, Color color) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(msg), backgroundColor: color));
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ToDoProvider>(
      builder: (context, todoProvider, child) {
        if (todoProvider.snackMessage != null) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            _showSnack(
              context,
              todoProvider.snackMessage!,
              todoProvider.snackColor ?? Colors.black,
            );
            todoProvider.clearSnack();
          });
        }

        return Scaffold(
          backgroundColor: const Color.fromARGB(255, 250, 243, 186),
          appBar: AppBar(
            backgroundColor: const Color.fromARGB(255, 250, 243, 186),
            title: const Text("Todo App"),
            centerTitle: true,
          ),
          body: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: todoProvider.todoController,
                      ),
                    ),
                    ElevatedButton(
                      onPressed: todoProvider.submit,
                      child: Text(todoProvider.isEditing ? "Update" : "Submit"),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                todoProvider.todos.isEmpty
                    ? const Text("Empty data")
                    : Expanded(
                        child: ListView.builder(
                          itemCount: todoProvider.todos.length,
                          itemBuilder: (context, index) {
                            return ListTile(
                              title: Text(todoProvider.todos[index].title),
                              trailing: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  IconButton(
                                    icon: const Icon(
                                      Icons.edit,
                                      color: Colors.blue,
                                    ),
                                    onPressed: () =>
                                        todoProvider.startEdit(index),
                                  ),
                                  IconButton(
                                    icon: const Icon(
                                      Icons.delete,
                                      color: Colors.red,
                                    ),
                                    onPressed: () =>
                                        todoProvider.removeTodo(index),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
              ],
            ),
          ),
        );
      },
    );
  }
}
