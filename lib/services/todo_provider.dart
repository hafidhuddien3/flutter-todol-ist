
import 'package:flutter_application_261/storage/shared_todo.dart';
import 'package:flutter_application_261/storage/shared_todo_API.dart';
import 'package:flutter_application_261/type/todo.dart';

abstract class ITodoService {
  Future<void> saveTodos(List<Todo> todos);
  Future<List<Todo>> getTodos();
  Future<void> clearTodos();
  Future<void> updateTodo(Todo updatedTodo);
  Future<void> toggleTodo(String id);
  Future<void> deleteTodo(String id);
  Future<Todo?> getTodoById(String id);
}

// Switch flag
bool useApiProvider = false; 

// Choose implementation here
final ITodoService storageProvider = useApiProvider
    ? TodoStorageAPIService()
    : TodoStorageService();
