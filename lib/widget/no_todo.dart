import 'package:flutter/material.dart';

class NoToDo extends StatelessWidget {
  final String studentName;

  const NoToDo({super.key, required this.studentName});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset('assets/images/todo.webp', width: 100, height: 100),
          const SizedBox(height: 12),
          const Text(
            'No tasks yet!',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          Text(
            "This is $studentName's Tasks.\nTap the + button to add your first task.",
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 14, height: 1.5),
          ),
        ],
      ),
    );
  }
}
