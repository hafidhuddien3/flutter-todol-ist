import 'package:flutter/material.dart';
import 'package:flutter_application_261/http/api.dart';
import 'package:flutter_application_261/services/todo_provider.dart';
import 'package:flutter_application_261/storage/shared_todo.dart';
import 'package:flutter_application_261/storage/shared_todo_API.dart';
import 'package:flutter_application_261/type/todo.dart';
import 'package:flutter_application_261/widget/todo_table.dart';

class TodoScreen extends StatefulWidget {
  const TodoScreen({super.key});

  @override
  State<TodoScreen> createState() => _TodoScreenState();
}

class _TodoScreenState extends State<TodoScreen> {
  bool useApi = useApiProvider;

  ITodoService get storage =>
      useApi ? TodoStorageAPIService() : TodoStorageService();

  List<Todo> todos = [];

  @override
  void initState() {
    super.initState();
    _loadTodos();
  }

  Future<void> _loadTodos() async {
    print('useApi-' + useApi.toString());
    if (useApi == true) {
      final loaded = await storage.getTodos();
      if (loaded.isNotEmpty) {
        setState(() {
          todos = loaded;
        });
        // do something with loaded
      } else {
        final todosAPI = await getTodosAPI();
        print('todos' + todos.toString());
        final todosTypeConvert =
            todosAPI.map((item) => Todo.fromJson(item)).toList();
        storage.saveTodos(todosTypeConvert);
        setState(() {
          todos = todosAPI.map((item) => Todo.fromJson(item)).toList();
        });
      }
    } else {
      final loaded = await storage.getTodos();
      setState(() {
        todos = loaded;
      });
    }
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
        Navigator.pushNamed(context, '/form', arguments: id);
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
