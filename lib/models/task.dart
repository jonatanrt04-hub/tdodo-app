class Task {
  String title;
  String description;
  TaskStatus status;
  List<Comment> comments;

  Task({
    required this.title,
    required this.description,
    this.status = TaskStatus.pending,
    List<Comment>? comments,
  }) : comments = comments ?? [];

  void toggleDone() {
    status = status == TaskStatus.done ? TaskStatus.pending : TaskStatus.done;
  }
}

enum TaskStatus { pending, inProgress, done }

class Comment {
  String username;
  String text;
  String avatarUrl;

  Comment({required this.username, required this.text, required this.avatarUrl});
}
