import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todoapp/login/login_screen.dart';
import 'package:todoapp/model/todo_model.dart';
import 'package:todoapp/services/auth_services.dart';
import 'package:todoapp/services/database_services.dart';
import 'package:todoapp/pendingdata/pendingcubit.dart';

import 'package:todoapp/completeddata/completedcubit.dart';

import 'package:todoapp/widgets/pending_widget.dart';
import 'package:todoapp/widgets/completed_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _buttonIndex = 0;

  @override
  Widget build(BuildContext context) {
    final database = DatabaseServices();

    return MultiBlocProvider(
      providers: [
        BlocProvider(
            create: (_) => PendingCubit(database)),
        BlocProvider(
            create: (_) => CompletedCubit(database)),
      ],
      child: Scaffold(
        backgroundColor: const Color(0xFF1d2630),
        appBar: AppBar(
          backgroundColor: const Color(0xFF1d2630),
          foregroundColor: Colors.white,
          title: Text('Todo'),
          actions: [
            IconButton(
                onPressed: () async {
                  await AuthServices().signOut();
                  Navigator.pushReplacement(context,
                      MaterialPageRoute(builder: (_) => LoginScreen()));
                },
                icon: Icon(Icons.exit_to_app)),
          ],
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    InkWell(
                      borderRadius: BorderRadius.circular(10),
                      onTap: () {
                        setState(() {
                          _buttonIndex = 0;
                        });
                      },
                      child: Container(
                        height: 50,
                        width: MediaQuery.of(context).size.width / 2.2,
                        decoration: BoxDecoration(
                          color: _buttonIndex == 0 ? Colors.indigo : Colors.white,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Center(
                          child: Text(
                            'Pending',
                            style: TextStyle(
                              fontSize: _buttonIndex == 0 ? 16 : 14,
                              fontWeight: FontWeight.w500,
                              color: _buttonIndex == 0 ? Colors.white : Colors.black38,
                            ),
                          ),
                        ),
                      ),
                    ),
                    InkWell(
                      borderRadius: BorderRadius.circular(10),
                      onTap: () {
                        setState(() {
                          _buttonIndex = 1;
                        });
                      },
                      child: Container(
                        height: 50,
                        width: MediaQuery.of(context).size.width / 2.2,
                        decoration: BoxDecoration(
                          color: _buttonIndex == 1 ? Colors.indigo : Colors.white,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Center(
                          child: Text(
                            'Completed',
                            style: TextStyle(
                              fontSize: _buttonIndex == 1 ? 16 : 14,
                              fontWeight: FontWeight.w500,
                              color: _buttonIndex == 1 ? Colors.white : Colors.black38,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 30),
                _buttonIndex == 0
                    ? PendingWidget()
                    : CompletedWidget(),
              ],
            ),
          ),
        ),
        floatingActionButton: FloatingActionButton(
          backgroundColor: Colors.white,
          child: Icon(Icons.add),
          onPressed: () {
            _showTaskDialog(context);
          },
        ),
      ),
    );
  }

  void _showTaskDialog(BuildContext context, {TodoModel? todo}) {
    final TextEditingController _titleController =
    TextEditingController(text: todo?.title);
    final TextEditingController _descriptionController =
    TextEditingController(text: todo?.description);
    final database = DatabaseServices();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: Colors.white,
        title: Text(
          todo == null ? "Add Task" : "Edit Task",
          style: TextStyle(fontWeight: FontWeight.w500),
        ),
        content: SingleChildScrollView(
          child: Column(
            children: [
              TextField(
                controller: _titleController,
                decoration: InputDecoration(
                  labelText: "Title",
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 10),
              TextField(
                controller: _descriptionController,
                decoration: InputDecoration(
                  labelText: "Description",
                  border: OutlineInputBorder(),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("Cancel"),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.indigo,
              foregroundColor: Colors.white,
            ),
            onPressed: () async {
              if (todo == null) {
                await database.addTodoTask(
                    _titleController.text, _descriptionController.text);
              } else {
                await database.updateTodo(
                    todo.id, _titleController.text, _descriptionController.text);
              }
              Navigator.pop(context);
            },
            child: Text(todo == null ? "Add" : "Update"),
          ),
        ],
      ),
    );
  }
}
