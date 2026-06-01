import 'dart:convert';
import 'package:flutter_application_261/services/todo_provider.dart';
import 'package:flutter_application_261/type/todo.dart';
import 'package:shared_preferences/shared_preferences.dart';

class TodoStorageAPIService implements ITodoService {
  static const String _todosKey = 'todos-API';

  /// Save list of todos
  Future<void> saveTodos(List<Todo> todos) async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = jsonEncode(todos.map((t) => t.toJson()).toList());
    await prefs.setString(_todosKey, jsonString);
  }

  /// Retrieve list of todos
  Future<List<Todo>> getTodos() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(_todosKey);
    if (jsonString != null) {
      final List decoded = jsonDecode(jsonString);
      return decoded.map((item) => Todo.fromJson(item)).toList();
    }
    return [];
  }

  /// Clear todos
  Future<void> clearTodos() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_todosKey);
  }

  /// Update a todo by id
  Future<void> updateTodo(Todo updatedTodo) async {
    final todos = await getTodos();
    final index = todos.indexWhere((t) => t.id == updatedTodo.id);
    if (index != -1) {
      todos[index] = updatedTodo;
      await saveTodos(todos);
    }
  }

  /// Toggle completion status by id
  Future<void> toggleTodo(String id) async {
    final todos = await getTodos();
    final index = todos.indexWhere((t) => t.id == id);
    if (index != -1) {
      final todo = todos[index];
      todos[index] = Todo(
        id: todo.id,
        todo: todo.todo,
        completed: !todo.completed,
      );
      await saveTodos(todos);
    }
  }

  /// Delete a todo by id
  Future<void> deleteTodo(String id) async {
    final todos = await getTodos();
    todos.removeWhere((t) => t.id == id);
    await saveTodos(todos);
  }

  /// Get a single todo by id
  Future<Todo?> getTodoById(String id) async {
    final todos = await getTodos();
    try {
      return todos.firstWhere((t) => t.id == id);
    } catch (e) {
      return null;
    }
  }
}
