import 'package:flutter/material.dart';
import 'package:flutter_application_261/storage/shared_todo.dart';
import 'package:flutter_application_261/type/todo.dart';
import 'package:flutter_application_261/widget/todo_table.dart';

class TodoScreen extends StatefulWidget {
  const TodoScreen({super.key});

  @override
  State<TodoScreen> createState() => _TodoScreenState();
}

class _TodoScreenState extends State<TodoScreen> {
  final storage = TodoStorageService();
  List<Todo> todos = [];

  @override
  void initState() {
    super.initState();
    _loadTodos();
  }

  Future<void> _loadTodos() async {
    final loaded = await storage.getTodos();
    setState(() {
      todos = loaded;
    });
  }

  @override
  Widget build(BuildContext context) {
    return TodoTable(
      todos: todos,
      onToggle: (id) async {
        await storage.toggleTodo(id);
        _loadTodos();
      },
      onDelete: (id) async {
        await storage.deleteTodo(id);
        _loadTodos();
      },
      onEdit: (id) {
        print('id-'+id);
        Navigator.pushNamed(
          context,
          '/form',
          arguments: id, 
        );
      },
    );
  }
}

// Dummy todos
List<Todo> todos = [
  Todo(id: "1", todo: "Learn Flutter", completed: false),
  Todo(id: "2", todo: "Build Todo App", completed: true),
  Todo(id: "3", todo: "Test API integration", completed: false),
];
