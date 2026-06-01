
class Todo {
  final String id;
  final String todo;
  final bool completed;

  Todo({required this.id, required this.todo, required this.completed});

  // Convert Todo to Map
  Map<String, dynamic> toJson() => {
        "id": id,
        "todo": todo,
        "completed": completed,
      };

  // Create Todo from Map
  factory Todo.fromJson(Map<String, dynamic> json) => Todo(
        id: json['id'].toString(),
        todo: json["todo"],
        completed: json["completed"],
      );
}
