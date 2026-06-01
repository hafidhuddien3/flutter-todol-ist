import 'package:flutter/material.dart';
import 'package:flutter_application_261/screen/form.dart';
import 'package:flutter_application_261/screen/todo_table_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Todo List',
      theme: ThemeData(primarySwatch: Colors.blue),
      initialRoute: '/',
      routes: {
        '/form': (context) {
          final args = ModalRoute.of(context)!.settings.arguments;
          final id = args != null ? args as String : null;
          return TodoForm(todoId: id);
        },
        '/': (context) => TodoScreen(),
      },
    );
  }
}
