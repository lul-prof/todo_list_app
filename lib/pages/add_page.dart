import 'package:flutter/material.dart';
import 'package:todo_list_app/pages/todos_page.dart';
import 'package:todo_list_app/services/database_service.dart';
import '../models/todos_model.dart';

class AddPage extends StatefulWidget {
  final Todo? todo;
  const AddPage({super.key, this.todo});

  @override
  State<AddPage> createState() => _AddPageState();
}

class _AddPageState extends State<AddPage> {
  final _formKey = GlobalKey<FormState>();
  final DatabaseService _databaseService = DatabaseService();
  TextEditingController titleController = TextEditingController();
  TextEditingController descrController = TextEditingController();

  void validate() {
    if (titleController.text.isEmpty || descrController.text.isEmpty) {
      showDialog(
        context: context,
        builder: (context) {
          return AlertDialog.adaptive(
            title: Text('Please Fill In all the fields First!'),
            icon: IconButton(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: Icon(Icons.close),
            ),
          );
        },
      );
    } else {
      showDialog(
        context: context,
        builder: (context) {
          return AlertDialog.adaptive(
            title: Text('Todo Added Successfully'),
            icon: IconButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) {
                      return TodosPage();
                    },
                  ),
                );
              },
              icon: Icon(Icons.close),
            ),
          );
        },
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.todo == null ? 'Add Todo' : 'Edit Todo'),
        leading: IconButton(
          padding: EdgeInsets.symmetric(vertical: 10.0),
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_circle_left),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 20.0),
          child: Center(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(50.0),
                      child: Column(
                        children: [
                          TextFormField(
                            controller: titleController,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please enter a title';
                              }
                              return null;
                            },
                            decoration: InputDecoration(
                              icon: Icon(Icons.title),
                              hint: Text('Title'),
                              border: OutlineInputBorder(),
                            ),
                          ),
                          SizedBox(height: 25.0),
                          TextFormField(
                            controller: descrController,
                            decoration: InputDecoration(
                              icon: Icon(Icons.description),
                              hint: Text('Description'),
                              border: OutlineInputBorder(),
                            ),
                          ),
                          SizedBox(height: 25.0),

                          FilledButton(
                            onPressed: () async {
                              //validate();
                              if (_formKey.currentState!.validate()) {
                                if (widget.todo == null) {
                                  // Add new todo
                                  await _databaseService.insertTodo(
                                    Todo(
                                      title: titleController.text,
                                      description: descrController.text.isEmpty
                                          ? null
                                          : descrController.text,
                                    ),
                                  );
                                } else {
                                  // Update existing todo
                                  await _databaseService.updateTodo(
                                    Todo(
                                      id: widget.todo!.id,
                                      title: titleController.text,
                                      description: descrController.text.isEmpty
                                          ? null
                                          : descrController.text,
                                      isCompleted: widget.todo!.isCompleted,
                                      createdAt: widget.todo!.createdAt,
                                    ),
                                  );
                                }
                                if (mounted) {
                                  Navigator.pop(context);
                                }
                              }
                            },
                            child: Text(widget.todo == null ? 'Add' : 'Update'),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    titleController.dispose();
    descrController.dispose();
    super.dispose();
  }
}
