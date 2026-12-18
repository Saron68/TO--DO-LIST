import 'package:flutter/material.dart';
import 'todo.dart';

class TodoListScreen extends StatelessWidget {
  final List<Todo> todos;
  final VoidCallback onAdd;
  final Function(Todo) onOpen;
  final Function(Todo) onToggle;
  final Function(Todo) onDelete;

  const TodoListScreen({
    super.key,
    required this.todos,
    required this.onAdd,
    required this.onOpen,
    required this.onToggle,
    required this.onDelete,
  });

  String formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('TaskFlow',
            style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: onAdd,
        child: const Icon(Icons.add),
      ),
      body: todos.isEmpty
          ? Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.check_circle_outline, size: 70),
                  const SizedBox(height: 12),
                  const Text('No todos yet',
                      style:
                          TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  const Text('Add your first todo to get started.'),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: onAdd,
                    child: const Text('Add your first todo'),
                  ),
                ],
              ),
            )
          : ListView.builder(
              itemCount: todos.length,
              itemBuilder: (context, index) {
                Todo todo = todos[index];
                return Card(
                  margin:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  child: ListTile(
                    leading: Checkbox(
                      value: todo.isDone,
                      onChanged: (value) => onToggle(todo),
                    ),
                    title: Text(
                      todo.title,
                      style: TextStyle(
                        decoration: todo.isDone
                            ? TextDecoration.lineThrough
                            : TextDecoration.none,
                      ),
                    ),
                    subtitle: todo.dueDate == null
                        ? null
                        : Text('Due: ${formatDate(todo.dueDate!)}'),
                    onTap: () => onOpen(todo),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete_outline),
                      onPressed: () => onDelete(todo),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
