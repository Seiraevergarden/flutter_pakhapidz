import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/todo_providers.dart';
import '../model/todo.dart';

class TodoItem extends StatelessWidget {
  final int index;
  final Todo todo;

  const TodoItem({super.key, required this.index, required this.todo});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Checkbox(
        value: todo.isDone,
        onChanged: (_) {
          context.read<TodoProvider>().toggleTodo(index);
        },
      ),
      title: Text(
        todo.title,
        style: TextStyle(
          decoration: todo.isDone ? TextDecoration.lineThrough : null,
        ),
      ),
      trailing: IconButton(
        icon: const Icon(Icons.delete, color: Colors.red),
        onPressed: () {
          context.read<TodoProvider>().removeTodo(index);
        },
      ),
    );
  }
}
