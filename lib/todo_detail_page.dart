import 'package:flutter/material.dart';
import 'todo_entity.dart';

class TodoDetailPage extends StatefulWidget {
  final ToDoEntity todo;
  final ValueChanged<ToDoEntity> onUpdate;

  const TodoDetailPage({super.key, required this.todo, required this.onUpdate});

  @override
  State<TodoDetailPage> createState() => _TodoDetailPageState();
}

class _TodoDetailPageState extends State<TodoDetailPage> {
  late ToDoEntity todo;

  @override
  void initState() {
    super.initState();
    todo = widget.todo;
  }

  void toggleFavorite() {
    setState(() {
      todo = todo.copyWith(isFavorite: !todo.isFavorite);
    });
    widget.onUpdate(todo);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            widget.onUpdate(todo);
            Navigator.of(context).pop();
          },
        ),
        title: const Text('To Do Detail'),
        actions: [
          IconButton(
            icon: Icon(todo.isFavorite ? Icons.star : Icons.star_border),
            onPressed: toggleFavorite,
          ),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              todo.title,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Text(
              todo.description?.isNotEmpty == true
                  ? todo.description!
                  : '세부 내용이 없습니다.',
              style: const TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
