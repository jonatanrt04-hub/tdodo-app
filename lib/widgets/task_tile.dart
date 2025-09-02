import 'package:flutter/material.dart';
import '../models/task.dart';

class TaskTile extends StatelessWidget {
  final Task task;
  final ValueChanged<bool?>? onChanged;
  final VoidCallback deleteTask;
  final VoidCallback onCommentPressed;
  final bool isWide;
  final ValueChanged<TaskStatus?>? onStatusChanged;

  const TaskTile({
    Key? key,
    required this.task,
    this.onChanged,
    required this.deleteTask,
    required this.onCommentPressed,
    this.isWide = false,
    this.onStatusChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Checkbox(
                  value: task.status == TaskStatus.done,
                  onChanged: onChanged,
                ),
                Expanded(child: Text(task.title, style: TextStyle(fontSize: 18))),
                IconButton(
                  icon: Icon(Icons.delete, color: Colors.red),
                  onPressed: deleteTask,
                ),
              ],
            ),
            Text(task.description),
            Row(
              children: [
                DropdownButton<TaskStatus>(
                  value: task.status,
                  items: TaskStatus.values
                      .map((status) => DropdownMenuItem(
                            value: status,
                            child: Text(status.toString().split('.').last),
                          ))
                      .toList(),
                  onChanged: onStatusChanged,
                ),
                Spacer(),
                IconButton(
                  icon: Icon(Icons.comment),
                  onPressed: onCommentPressed,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
