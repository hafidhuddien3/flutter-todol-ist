import 'package:flutter/material.dart';
import 'package:flutter_application_261/services/todo_provider.dart';
import 'package:flutter_application_261/type/todo.dart';

class TodoTable extends StatelessWidget {
  final List<Todo> todos;
  final void Function(String id) onToggle;
  final void Function(String id) onDelete;
  final void Function(String id) onEdit;

  const TodoTable({
    Key? key,
    required this.todos,
    required this.onToggle,
    required this.onDelete,
    required this.onEdit,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          useApiProvider == false ? "Todo (Local)" : "Todo (API)"
        ),
        const SizedBox(height: 20),
        ElevatedButton(
          onPressed: () {
            useApiProvider = !useApiProvider;
             Navigator.pushNamed(context, '/');
          },
          child: const Text("Change Local/API"),
        ),
        const SizedBox(height: 20),
        ElevatedButton(
          onPressed: () {
            Navigator.pushNamed(context, '/form');
          },
          child: const Text("Add Todo"),
        ),
        Expanded(
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: DataTable(
              columns: const [
                DataColumn(label: Text('#')),
                DataColumn(label: Text('Todo')),
                DataColumn(label: Text('Status')),
                DataColumn(label: Text('Actions')),
              ],
              rows:
                  todos.asMap().entries.map((entry) {
                    final index = entry.key;
                    final todo = entry.value;

                    return DataRow(
                      cells: [
                        DataCell(Text('${index + 1}')),
                        DataCell(Text(todo.todo)),
                        DataCell(
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Chip(
                                label: Text(
                                  todo.completed ? 'Completed' : 'Pending',
                                ),
                                backgroundColor:
                                    todo.completed
                                        ? Colors.green
                                        : Colors.orange,
                                labelStyle: const TextStyle(
                                  color: Colors.white,
                                ),
                              ),
                              IconButton(
                                icon: Icon(
                                  todo.completed
                                      ? Icons.check_circle
                                      : Icons.circle_outlined,
                                  color:
                                      todo.completed
                                          ? Colors.green
                                          : Colors.orange,
                                ),
                                onPressed: () => onToggle(todo.id),
                              ),
                            ],
                          ),
                        ),
                        DataCell(
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              IconButton(
                                icon: const Icon(
                                  Icons.edit,
                                  color: Colors.blue,
                                ),
                                onPressed: () => onEdit(todo.id),
                              ),
                              IconButton(
                                icon: const Icon(
                                  Icons.delete,
                                  color: Colors.red,
                                ),
                                onPressed: () {
                                  showDialog(
                                    context: context,
                                    builder:
                                        (_) => AlertDialog(
                                          title: const Text('Confirm Delete'),
                                          content: const Text('Delete Todo?'),
                                          actions: [
                                            TextButton(
                                              onPressed:
                                                  () => Navigator.pop(context),
                                              child: const Text('Cancel'),
                                            ),
                                            TextButton(
                                              onPressed: () {
                                                Navigator.pop(context);
                                                onDelete(todo.id);
                                              },
                                              child: const Text('Delete'),
                                            ),
                                          ],
                                        ),
                                  );
                                },
                              ),
                            ],
                          ),
                        ),
                      ],
                    );
                  }).toList(),
            ),
          ),
        ),
      ],
    );
  }
}
