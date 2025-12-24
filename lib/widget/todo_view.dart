import 'package:flutter/material.dart';
import '../todo_entity.dart';
import '../todo_detail_page.dart';

class ToDoView extends StatelessWidget {
  final ToDoEntity todo;
  final VoidCallback onToggleDone;
  final VoidCallback onToggleFavorite;
  final ValueChanged<ToDoEntity> onUpdateFromDetail;

  const ToDoView({
    super.key,
    required this.todo,
    required this.onToggleDone,
    required this.onToggleFavorite,
    required this.onUpdateFromDetail,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder:
                (_) => TodoDetailPage(todo: todo, onUpdate: onUpdateFromDetail),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 8),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            /// Done 아이콘
            IconButton(
              icon: Icon(
                todo.isDone ? Icons.check_circle : Icons.circle_outlined,
              ),
              onPressed: onToggleDone,
            ),

            const SizedBox(width: 12),

            /// Title
            Expanded(
              child: Text(
                todo.title,
                style: TextStyle(
                  fontSize: 16,
                  decoration:
                      todo.isDone
                          ? TextDecoration.lineThrough
                          : TextDecoration.none,
                ),
              ),
            ),

            const SizedBox(width: 12),

            /// Favorite 아이콘
            IconButton(
              icon: Icon(todo.isFavorite ? Icons.star : Icons.star_border),
              onPressed: onToggleFavorite,
            ),
          ],
        ),
      ),
    );
  }
}
