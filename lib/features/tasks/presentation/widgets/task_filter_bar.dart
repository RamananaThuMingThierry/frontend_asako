import 'package:asako/features/tasks/data/models/task_model.dart';
import 'package:asako/features/tasks/presentation/controllers/task_controller.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';


class TaskFilterBar extends StatelessWidget {
  const TaskFilterBar({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = context.watch<TasksController>();
    final dateLabel = ctrl.filterDate ?? "Date";

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          const SizedBox(width: 8),

          // Status
          DropdownButton<TaskStatus?>(
            value: ctrl.filterStatus,
            hint: const Text("Status"),
            items: [
              const DropdownMenuItem(value: null, child: Text("Tous")),
              ...TaskStatus.values.map((s) => DropdownMenuItem(value: s, child: Text(s.name))),
            ],
            onChanged: (v) {
              ctrl.setStatusFilter(v);
              ctrl.applyFiltersAndReload();
            },
          ),
          const SizedBox(width: 12),

          // Priority
          DropdownButton<TaskPriority?>(
            value: ctrl.filterPriority,
            hint: const Text("Priority"),
            items: [
              const DropdownMenuItem(value: null, child: Text("Toutes")),
              ...TaskPriority.values.map((p) => DropdownMenuItem(value: p, child: Text(p.name))),
            ],
            onChanged: (v) {
              ctrl.setPriorityFilter(v);
              ctrl.applyFiltersAndReload();
            },
          ),
          const SizedBox(width: 12),

          // Date picker
          OutlinedButton(
            onPressed: () async {
              final now = DateTime.now();
              final picked = await showDatePicker(
                context: context,
                firstDate: DateTime(now.year - 2),
                lastDate: DateTime(now.year + 2),
                initialDate: now,
              );
              if (picked != null) {
                final s = DateFormat("yyyy-MM-dd").format(picked);
                ctrl.setDateFilter(s);
                ctrl.applyFiltersAndReload();
              }
            },
            child: Text(dateLabel),
          ),
          const SizedBox(width: 12),

          TextButton(
            onPressed: () {
              ctrl.clearFilters();
              ctrl.loadTasks();
            },
            child: const Text("Reset"),
          ),

          const SizedBox(width: 8),
        ],
      ),
    );
  }
}
