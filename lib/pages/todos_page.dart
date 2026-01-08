import 'package:flutter/material.dart';
import 'package:todo_list_app/models/todos_model.dart';
import 'package:todo_list_app/pages/add_page.dart';
import 'package:todo_list_app/services/database_service.dart';

class TodosPage extends StatefulWidget {
  const TodosPage({super.key});

  @override
  State<TodosPage> createState() => _TodosPageState();
}

class _TodosPageState extends State<TodosPage> {
  final DatabaseService _databaseService = DatabaseService();
  List<Todo> _todos = [];

  bool isChecked = true;

  @override
  void initState() {
    super.initState();
    _loadTodos();
  }

  Future<void> _loadTodos() async {
    List<Todo> todos = await _databaseService.getAllTodos();
    setState(() {
      _todos = todos;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          padding: EdgeInsets.symmetric(vertical: 10.0),
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_circle_left),
        ),
      ),

      body: _todos.isEmpty
          ? Center(child: Text('No Todos yet!'))
          : ListView.builder(
              itemCount: _todos.length,
              itemBuilder: (context, index) {
                Todo todo = _todos[index];
                return ListTile(
                  leading: Checkbox(
                    value: todo.isCompleted,
                    onChanged: (bool? value) async {
                      await _databaseService.toggleTodoStatus(
                        todo.id!,
                        value ?? false,
                      );
                      _loadTodos();
                    },
                  ),
                  title: Text(
                    todo.title,
                    style: TextStyle(
                      decoration: todo.isCompleted
                          ? TextDecoration.lineThrough
                          : null,
                    ),
                  ),
                  subtitle: todo.description != null
                      ? Text(todo.description!)
                      : null,
                  trailing: IconButton(
                    icon: Icon(Icons.delete, color: Colors.red),
                    onPressed: () async {
                      await _databaseService.deleteTodo(todo.id!);
                      _loadTodos();
                    },
                  ),
                  onTap: () async {
                    await Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => AddPage(todo:todo)),
                    );
                    _loadTodos();
                  },
                );
              },
            ),
    );
  }
}
