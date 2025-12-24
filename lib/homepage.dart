import 'package:flutter/material.dart';
import 'add_todo_bottom_sheet.dart';
import 'widget/todo_view.dart';
import 'todo_entity.dart';
import 'widget/no_todo.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<ToDoEntity> todos = [];

  void addTodo() async {
    final result = await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) => const AddTodoBottomSheet(),
    );

    if (result == null) return;

    setState(() {
      todos.add(
        ToDoEntity(
          title: result['title'],
          description: result['description'],
          isFavorite: result['isFavorite'],
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    const String studentName = 'Euna';

    return Scaffold(
      resizeToAvoidBottomInset: false,

      appBar: AppBar(
        title: Text(
          "$studentName's Tasks",
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child:
            todos.isEmpty
                ? NoToDo(studentName: studentName)
                : ListView.builder(
                  itemCount: todos.length,
                  itemBuilder: (context, index) {
                    final todo = todos[index];

                    return ToDoView(
                      todo: todo,
                      onToggleDone: () {
                        setState(() {
                          todos[index] = todo.copyWith(isDone: !todo.isDone);
                        });
                      },
                      onToggleFavorite: () {
                        setState(() {
                          todos[index] = todo.copyWith(
                            isFavorite: !todo.isFavorite,
                          );
                        });
                      },
                      onUpdateFromDetail: (ToDoEntity value) {},
                    );
                  },
                ),
      ),

      // body: Padding(
      //   padding: const EdgeInsets.all(20),
      //   child: Container(
      //     padding: const EdgeInsets.all(20),
      //     decoration: BoxDecoration(
      //       color: Colors.grey.shade200,
      //       borderRadius: BorderRadius.circular(12),
      //     ),
      //     child: Column(
      //       mainAxisSize: MainAxisSize.min,
      //       children: [
      //         Image.asset('assets/images/todo.webp', width: 100, height: 100),

      //         const SizedBox(height: 12),

      //         const Text(
      //           'No tasks yet!',
      //           style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      //         ),

      //         const SizedBox(height: 12),

      //         Text(
      //           "This is $studentName's Tasks.\nTap the + button to add your first task.",
      //           textAlign: TextAlign.center,
      //           style: const TextStyle(fontSize: 14, height: 1.5),
      //         ),

      //         const SizedBox(height: 12),

      //         GestureDetector(
      //           onTap: addTodo,
      //           child: Container(
      //             width: 48,
      //             height: 48,
      //             decoration: const BoxDecoration(
      //               color: Colors.blue,
      //               shape: BoxShape.circle,
      //             ),
      //             child: const Icon(Icons.add, color: Colors.white, size: 24),
      //           ),
      //         ),
      //       ],
      //     ),
      //   ),
      // ),
      floatingActionButton: FloatingActionButton(
        onPressed: addTodo,
        child: const Icon(Icons.add),
      ),
    );
  }
}
