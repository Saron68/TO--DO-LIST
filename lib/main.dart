import 'package:flutter/material.dart';
import 'todo.dart';
import 'todo_list_screen.dart';
import 'todo_detail_screen.dart';

void main() {
  runApp(const TaskFlowApp());
}

class TaskFlowApp extends StatefulWidget {
  const TaskFlowApp({super.key});

  @override
  State<TaskFlowApp> createState() => _TaskFlowAppState();
}

class _TaskFlowAppState extends State<TaskFlowApp> {
  final List<Todo> todos = [];
  final _navigatorKey = GlobalKey<NavigatorState>();

  void addTodo(Todo todo) {
    setState(() {
      todos.add(todo);
    });
  }

  void updateTodo(Todo updatedTodo) {
    setState(() {
      int index = todos.indexWhere((todo) => todo.id == updatedTodo.id);
      if (index != -1) todos[index] = updatedTodo;
    });
  }

  void toggleTodo(Todo todo) {
    setState(() {
      int index = todos.indexWhere((item) => item.id == todo.id);
      todos[index] = Todo(
        id: todo.id,
        title: todo.title,
        note: todo.note,
        dueDate: todo.dueDate,
        isDone: !todo.isDone,
      );
    });
  }

  void deleteTodo(Todo todo) {
    int oldIndex = todos.indexOf(todo);
    setState(() {
      todos.remove(todo);
    });

    ScaffoldMessenger.of(_navigatorKey.currentContext!).clearSnackBars();
    ScaffoldMessenger.of(_navigatorKey.currentContext!).showSnackBar(
      SnackBar(
        content: const Text('Todo deleted'),
        action: SnackBarAction(
          label: 'UNDO',
          onPressed: () {
            setState(() {
              todos.insert(oldIndex, todo);
            });
          },
        ),
      ),
    );
  }

  void openNewTodo() {
    _navigatorKey.currentState!.push(
      MaterialPageRoute(
        builder: (context) => TodoDetailScreen(onSave: addTodo),
      ),
    );
  }

  void openTodo(Todo todo) {
    _navigatorKey.currentState!.push(
      MaterialPageRoute(
        builder: (context) => TodoDetailScreen(
          todo: todo,
          onSave: updateTodo,
          onDelete: () {
            setState(() {
              todos.removeWhere((item) => item.id == todo.id);
            });
            _navigatorKey.currentState!.pop();
            ScaffoldMessenger.of(_navigatorKey.currentContext!).showSnackBar(
              const SnackBar(content: Text('Todo deleted')),
            );
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'To Do List',
      navigatorKey: _navigatorKey,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: Colors.indigo,
        useMaterial3: true,
      ),
      home: TodoListScreen(
        todos: todos,
        onAdd: openNewTodo,
        onOpen: openTodo,
        onToggle: toggleTodo,
        onDelete: deleteTodo,
      ),
    );
  }
}
