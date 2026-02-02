import 'package:asako/features/tasks/data/models/task_model.dart';
import 'package:flutter/material.dart';

class TaskTile extends StatelessWidget {
  final TaskModel task;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const TaskTile({
    super.key,
    required this.task,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(task.title),
        subtitle: Text(
          [
            if (task.description != null && task.description!.isNotEmpty) task.description!,
            "date: ${task.date}",
            if (task.time != null) "time: ${task.time}",
            "status: ${task.status.name}",
            "priority: ${task.priority.name}",
          ].join(" • "),
        ),
        trailing: PopupMenuButton<String>(
          onSelected: (v) {
            if (v == "edit") onEdit();
            if (v == "delete") onDelete();
          },
          itemBuilder: (_) => const [
            PopupMenuItem(value: "edit", child: Text("Edit")),
            PopupMenuItem(value: "delete", child: Text("Delete")),
          ],
        ),
      ),
    );
  }
}
