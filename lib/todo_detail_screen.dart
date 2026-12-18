import 'package:flutter/material.dart';
import 'todo.dart';

class TodoDetailScreen extends StatefulWidget {
  final Todo? todo;
  final Function(Todo) onSave;
  final VoidCallback? onDelete;

  const TodoDetailScreen({
    super.key,
    this.todo,
    required this.onSave,
    this.onDelete,
  });

  @override
  State<TodoDetailScreen> createState() => _TodoDetailScreenState();
}

class _TodoDetailScreenState extends State<TodoDetailScreen> {
  late TextEditingController titleController;
  late TextEditingController noteController;
  DateTime? dueDate;

  @override
  void initState() {
    super.initState();
    titleController =
        TextEditingController(text: widget.todo?.title ?? '');
    noteController =
        TextEditingController(text: widget.todo?.note ?? '');
    dueDate = widget.todo?.dueDate;

    titleController.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    titleController.dispose();
    noteController.dispose();
    super.dispose();
  }

  Future<void> chooseDate() async {
    DateTime today = DateTime.now();
    DateTime? selectedDate = await showDatePicker(
      context: context,
      initialDate: dueDate ?? today,
      firstDate: DateTime(2020),
      lastDate: DateTime(2035),
    );

    if (selectedDate != null) {
      setState(() {
        dueDate = selectedDate;
      });
    }
  }

  void saveTodo() {
    String title = titleController.text.trim();
    if (title.isEmpty) return;

    Todo todo = Todo(
      id: widget.todo?.id ??
          DateTime.now().millisecondsSinceEpoch.toString(),
      title: title,
      note: noteController.text.trim(),
      dueDate: dueDate,
      isDone: widget.todo?.isDone ?? false,
    );

    widget.onSave(todo);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    bool isEditing = widget.todo != null;

    return Scaffold(
      appBar: AppBar(title: Text(isEditing ? 'Edit Todo' : 'New Todo')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            const Text('Title'),
            const SizedBox(height: 8),
            TextField(
              controller: titleController,
              decoration: const InputDecoration(
                hintText: 'Enter your task',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            const Text('Note (optional)'),
            const SizedBox(height: 8),
            TextField(
              controller: noteController,
              maxLines: 3,
              decoration: const InputDecoration(
                hintText: 'Add a note',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            const Text('Due date (optional)'),
            const SizedBox(height: 8),
            OutlinedButton.icon(
              onPressed: chooseDate,
              icon: const Icon(Icons.calendar_today),
              label: Text(
                dueDate == null
                    ? 'Choose date'
                    : '${dueDate!.day}/${dueDate!.month}/${dueDate!.year}',
              ),
            ),
            if (dueDate != null)
              TextButton(
                onPressed: () {
                  setState(() {
                    dueDate = null;
                  });
                },
                child: const Text('Remove due date'),
              ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed:
                  titleController.text.trim().isEmpty ? null : saveTodo,
              child: const Text('Save'),
            ),
            if (isEditing) ...[
              const SizedBox(height: 12),
              TextButton(
                onPressed: widget.onDelete,
                child: const Text('Delete Todo',
                    style: TextStyle(color: Colors.red)),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
