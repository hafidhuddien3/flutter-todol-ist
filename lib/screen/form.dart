import 'package:flutter/material.dart';
import 'package:flutter_application_261/services/todo_provider.dart';
import 'package:flutter_application_261/storage/shared_todo.dart';
import 'package:flutter_application_261/storage/shared_todo_API.dart';
import 'package:flutter_application_261/type/todo.dart';

class TodoForm extends StatefulWidget {
  final String? todoId;
  const TodoForm({super.key, this.todoId});

  @override
  TodoFormState createState() => TodoFormState();
}

class TodoFormState extends State<TodoForm>
    with SingleTickerProviderStateMixin {
  bool useApi = useApiProvider;

  ITodoService get storage =>
      useApi ? TodoStorageAPIService() : TodoStorageService();

  final _formKey = GlobalKey<FormState>();
  final _todoController = TextEditingController();

  bool _isLoading = false;
  bool _isSuccess = false;

  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  void showAlert(BuildContext context, String message) {
    showDialog(
      context: context,
      builder:
          (_) => AlertDialog(
            title: const Text('Alert'),
            content: Text(message),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Close'),
              ),
            ],
          ),
    );
  }

  @override
  void initState() {
    super.initState();
    _loadTodo(widget.todoId);

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    );

    _fadeAnimation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(_animationController);
  }

  Future<void> _loadTodo(id) async {
    final todo = await storage.getTodoById(widget.todoId ?? "");
    if (todo != null) {
      setState(() {
        _todoController.text = todo.todo;
      });
    } else {
      print("Todo not found");
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    _todoController.dispose();
    super.dispose();
  }

  Future<void> _submitForm(context) async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isLoading = true;
        _isSuccess = false;
      });

      if (widget.todoId != null) {
        // edit todo
        final existing = await storage.getTodoById(widget.todoId!);
        if (existing != null) {
          final updatedTodo = Todo(
            id: existing.id,
            todo: _todoController.text,
            completed: existing.completed,
          );
          await storage.updateTodo(updatedTodo);
        }
      } else {
        // add todo
        // Generate id from timestamp
        final id = DateTime.now().millisecondsSinceEpoch.toString();

        // Build Todo object directly
        final newTodo = Todo(
          id: id,
          todo: _todoController.text,
          completed: false,
        );

        // Load existing todos
        final todos = await storage.getTodos();

        // Add new todo
        todos.add(newTodo);

        // Save back to storage
        await storage.saveTodos(todos);

        print("Saved todos: ${todos.map((t) => t.todo).toList()}");

        // final result = await post(dataPost, context);
      }

      const result = true;

      if (result) {
        Navigator.pushNamed(context, '/');
      } else {
        // showAlert(context, result ? 'Login Successful' : 'Login Failed');
      }
      setState(() {
        _isLoading = false;
        _isSuccess = true;
      });

      _animationController.forward(from: 0);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.todoId != null;

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(isEdit ? 'Edit Todo' : 'Add Todo'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Form(
              key: _formKey,
              child: Column(
                children: [
                  TextFormField(
                    controller: _todoController,
                    decoration: const InputDecoration(labelText: 'Todo'),
                    validator: (value) => value!.isEmpty ? 'Todo' : null,
                  ),
                  const SizedBox(height: 20),
                  _isLoading
                      ? const CircularProgressIndicator()
                      : Column(
                        children: [
                          ElevatedButton(
                            onPressed: () => _submitForm(context),
                            child: Text(isEdit ? 'Edit Todo' : 'Add Todo'),
                          ),
                          const SizedBox(height: 20),
                        ],
                      ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
