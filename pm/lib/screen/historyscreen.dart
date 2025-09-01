import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/todo_providers.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final todos = context.watch<TodoProvider>().todos;

    return Scaffold(
      appBar: AppBar(
        title: const Text("History"),
      ),
      body: ListView.builder(
        itemCount: todos.length,
        itemBuilder: (ctx, i) {
          final todo = todos[i];
          return ListTile(
            title: Text(todo.title),
            subtitle: Text(todo.isDone ? "Done" : "Pending"),
          );
        },
      ),
    );
  }
}
