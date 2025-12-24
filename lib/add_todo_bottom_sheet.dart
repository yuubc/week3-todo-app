import 'package:flutter/material.dart';

class AddTodoBottomSheet extends StatefulWidget {
  const AddTodoBottomSheet({super.key});

  @override
  State<AddTodoBottomSheet> createState() => _AddTodoBottomSheetState();
}

class _AddTodoBottomSheetState extends State<AddTodoBottomSheet> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();

  final FocusNode _titleFocusNode = FocusNode();

  bool isFavorite = false;
  bool showDescription = false;

  void saveTodo() {
    if (_titleController.text.trim().isEmpty) return;

    Navigator.of(context).pop({
      'title': _titleController.text,
      'description': _descriptionController.text,
      'isFavorite': isFavorite,
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        top: 12,
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _titleController,
            focusNode: _titleFocusNode,
            autofocus: true,
            textInputAction: TextInputAction.done,
            style: const TextStyle(fontSize: 16),
            decoration: const InputDecoration(
              hintText: '새 할 일',
              border: InputBorder.none,
            ),
            onSubmitted: (_) => saveTodo(),
            onChanged: (_) => setState(() {}),
          ),

          Row(
            children: [
              if (!showDescription)
                IconButton(
                  icon: const Icon(Icons.short_text_rounded, size: 24),
                  onPressed: () {
                    setState(() {
                      showDescription = true;
                    });
                  },
                ),

              IconButton(
                icon: Icon(
                  isFavorite ? Icons.star : Icons.star_border,
                  size: 24,
                ),
                onPressed: () {
                  setState(() {
                    isFavorite = !isFavorite;
                  });
                },
              ),

              const Spacer(),

              TextButton(
                onPressed: _titleController.text.isEmpty ? null : saveTodo,
                child: Text(
                  '저장',
                  style: TextStyle(
                    color:
                        _titleController.text.isEmpty
                            ? Colors.grey
                            : Colors.blue,
                  ),
                ),
              ),
            ],
          ),

          if (showDescription)
            Expanded(
              child: TextField(
                controller: _descriptionController,
                maxLines: null,
                style: const TextStyle(fontSize: 14),
                decoration: const InputDecoration(
                  hintText: '세부정보 추가',
                  border: InputBorder.none,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
