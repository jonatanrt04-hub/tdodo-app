import 'package:flutter/material.dart';
import '../widgets/kanban_chart.dart';

class KanbanScreen extends StatelessWidget {
  final int completed;
  final int pending;
  final int deleted;

  const KanbanScreen({
    Key? key,
    required this.completed,
    required this.pending,
    required this.deleted,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Kanban Dashboard')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: KanbanChart(
          completed: completed,
          pending: pending,
          deleted: deleted,
        ),
      ),
    );
  }
}
