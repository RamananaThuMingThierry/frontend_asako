import 'package:asako/features/tasks/data/models/task_model.dart';
import 'package:asako/features/tasks/presentation/controllers/task_controller.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class TaskFormPage extends StatefulWidget {
  const TaskFormPage({super.key});

  @override
  State<TaskFormPage> createState() => _TaskFormPageState();
}

class _TaskFormPageState extends State<TaskFormPage> {
  final titleCtrl = TextEditingController();
  final descCtrl = TextEditingController();

  String date = DateFormat("yyyy-MM-dd").format(DateTime.now());
  String? time; // "HH:MM"

  TaskStatus status = TaskStatus.todo;
  TaskPriority priority = TaskPriority.base;

  TaskModel? editing;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final arg = ModalRoute.of(context)?.settings.arguments;
    if (arg is TaskModel && editing == null) {
      editing = arg;
      titleCtrl.text = arg.title;
      descCtrl.text = arg.description ?? "";
      date = arg.date;
      time = arg.time;
      status = arg.status;
      priority = arg.priority;
      setState(() {});
    }
  }

  @override
  void dispose() {
    titleCtrl.dispose();
    descCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      firstDate: DateTime(now.year - 2),
      lastDate: DateTime(now.year + 2),
      initialDate: DateTime.tryParse(date) ?? now,
    );
    if (picked != null) {
      setState(() => date = DateFormat("yyyy-MM-dd").format(picked));
    }
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(context: context, initialTime: TimeOfDay.now());
    if (picked != null) {
      final hh = picked.hour.toString().padLeft(2, '0');
      final mm = picked.minute.toString().padLeft(2, '0');
      setState(() => time = "$hh:$mm");
    }
  }

  Future<void> _save() async {
    final ctrl = context.read<TasksController>();

    final task = TaskModel(
      id: editing?.id ?? 0,
      title: titleCtrl.text.trim(),
      description: descCtrl.text.trim().isEmpty ? null : descCtrl.text.trim(),
      date: date,
      time: time,
      status: status,
      priority: priority,
      userId: editing?.userId ?? 0, // backend prend user via token
    );

    if (task.title.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Titre obligatoire")));
      return;
    }

    if (editing == null) {
      await ctrl.addTask(task);
    } else {
      await ctrl.editTask(editing!.id, task);
    }

    if (!mounted) return;
    if (ctrl.error != null) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(ctrl.error!)));
      return;
    }
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = editing != null;

    return Scaffold(
      appBar: AppBar(title: Text(isEdit ? "Edit Task" : "New Task")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            TextField(controller: titleCtrl, decoration: const InputDecoration(labelText: "Title")),
            const SizedBox(height: 12),
            TextField(controller: descCtrl, maxLines: 3, decoration: const InputDecoration(labelText: "Description (optional)")),
            const SizedBox(height: 12),

            Row(
              children: [
                Expanded(child: OutlinedButton(onPressed: _pickDate, child: Text("Date: $date"))),
                const SizedBox(width: 12),
                Expanded(child: OutlinedButton(onPressed: _pickTime, child: Text(time == null ? "Time" : "Time: $time"))),
              ],
            ),
            const SizedBox(height: 12),

            DropdownButtonFormField<TaskStatus>(
              value: status,
              items: TaskStatus.values.map((s) => DropdownMenuItem(value: s, child: Text(s.name))).toList(),
              onChanged: (v) => setState(() => status = v ?? TaskStatus.todo),
              decoration: const InputDecoration(labelText: "Status"),
            ),
            const SizedBox(height: 12),

            DropdownButtonFormField<TaskPriority>(
              value: priority,
              items: TaskPriority.values.map((p) => DropdownMenuItem(value: p, child: Text(p.name))).toList(),
              onChanged: (v) => setState(() => priority = v ?? TaskPriority.base),
              decoration: const InputDecoration(labelText: "Priority"),
            ),
            const SizedBox(height: 16),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _save,
                child: Text(isEdit ? "Update" : "Create"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
