import 'dart:convert';
import 'package:http/http.dart' as http;

const String baseUrl = "https://dummyjson.com";

/// Fetch all todos
Future<List<dynamic>> getTodosAPI() async {
  final url = Uri.parse("$baseUrl/todos");
  final response = await http.get(url);

  if (response.statusCode == 200) {
    return jsonDecode(response.body)["todos"];
  } else {
    throw Exception("Failed to load todos");
  }
}

/// Fetch todos by user ID
Future<List<dynamic>> getTodosByUserAPI(int userId) async {
  final url = Uri.parse("$baseUrl/todos/user/$userId");
  final response = await http.get(url);

  if (response.statusCode == 200) {
    return jsonDecode(response.body)["todos"];
  } else {
    throw Exception("Failed to load todos for user $userId");
  }
}

/// Add a new todo
Future<Map<String, dynamic>> addTodoAPI(Map<String, dynamic> todo) async {
  final url = Uri.parse("$baseUrl/todos/add");
  final response = await http.post(
    url,
    headers: {"Content-Type": "application/json"},
    body: jsonEncode(todo),
  );

  if (response.statusCode == 200) {
    return jsonDecode(response.body);
  } else {
    throw Exception("Failed to add todo");
  }
}

/// Update an existing todo
Future<Map<String, dynamic>> updateTodoAPI(Map<String, dynamic> todo) async {
  final url = Uri.parse("$baseUrl/todos/${todo['id']}");
  final editTodo = {
    "todo": todo["todo"],
    "completed": todo["completed"],
    "userId": todo["userId"],
  };

  final response = await http.put(
    url,
    headers: {"Content-Type": "application/json"},
    body: jsonEncode(editTodo),
  );

  if (response.statusCode == 200) {
    return jsonDecode(response.body);
  } else {
    throw Exception("Failed to update todo");
  }
}

/// Toggle todo completion status
Future<Map<String, dynamic>> toggleTodoAPI(Map<String, dynamic> todo) async {
  final url = Uri.parse("$baseUrl/todos/${todo['id']}");
  final response = await http.put(
    url,
    headers: {"Content-Type": "application/json"},
    body: jsonEncode({"completed": !(todo["completed"] as bool)}),
  );

  if (response.statusCode == 200) {
    return jsonDecode(response.body);
  } else {
    throw Exception("Failed to toggle todo");
  }
}

/// Delete a todo by ID
Future<bool> deleteTodoAPI(String id) async {
  final url = Uri.parse("$baseUrl/todos/$id");
  final response = await http.delete(url);

  if (response.statusCode == 200) {
    return true;
  } else {
    throw Exception("Failed to delete todo");
  }
}
