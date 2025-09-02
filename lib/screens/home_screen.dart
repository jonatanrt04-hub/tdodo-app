import 'package:flutter/material.dart';
import '../models/task.dart';
import '../widgets/task_tile.dart';
import 'kanban_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Task> tasks = [];
  int countDeleted = 0;

  final TextEditingController titleController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();

  int countCompleted() => tasks.where((t) => t.status == TaskStatus.done).length;
  int countPending() => tasks.where((t) => t.status != TaskStatus.done).length;

  void addTask() {
    if (titleController.text.isEmpty) return;
    setState(() {
      tasks.add(Task(
        title: titleController.text,
        description: descriptionController.text,
      ));
    });
    titleController.clear();
    descriptionController.clear();
  }

  void toggleTask(Task task) {
    setState(() {
      task.toggleDone();
    });
  }

  void deleteTask(Task task) {
    setState(() {
      tasks.remove(task);
      countDeleted++;
    });
  }

  void addComment(Task task, String text) {
    setState(() {
      task.comments.add(Comment(
        username: 'User1',
        text: text,
        avatarUrl: 'https://sklc-tinymce-2021.s3.amazonaws.com/comp/2023/04/full-stack%20web%20development_1681290664.png',
      ));
    });
  }

  void showCommentDialog(Task task) {
    TextEditingController commentController = TextEditingController();
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Add Comment'),
        content: TextField(
          controller: commentController,
          decoration: const InputDecoration(hintText: 'Enter comment'),
        ),
        actions: [
          TextButton(
            onPressed: () {
              addComment(task, commentController.text);
              Navigator.pop(context);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  void goToKanban() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => KanbanScreen(
          completed: countCompleted(),
          pending: countPending(),
          deleted: countDeleted,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Penta Post Tasks'),
        actions: [
          IconButton(
            icon: const Icon(Icons.bar_chart),
            onPressed: goToKanban,
          ),
        ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          bool isWide = constraints.maxWidth > 600;

          return Row(
            children: [
              Expanded(
                flex: isWide ? 1 : 0,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      TextField(
                        controller: titleController,
                        decoration: const InputDecoration(hintText: 'Task Title'),
                      ),
                      const SizedBox(height: 8),
                      TextField(
                        controller: descriptionController,
                        decoration: const InputDecoration(hintText: 'Task Description'),
                      ),
                      const SizedBox(height: 8),
                      ElevatedButton(
                        onPressed: addTask,
                        child: const Text('Save Task'),
                      ),
                    ],
                  ),
                ),
              ),
              Expanded(
                flex: 2,
                child: ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: tasks.length,
                  itemBuilder: (context, index) {
                    final task = tasks[index];
                    return TaskTile(
                      task: task,
                      onChanged: (value) => toggleTask(task),
                      deleteTask: () => deleteTask(task),
                      onCommentPressed: () => showCommentDialog(task),
                      isWide: isWide,
                      onStatusChanged: (newStatus) {
                        setState(() {
                          if (newStatus != null) task.status = newStatus;
                        });
                      },
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
