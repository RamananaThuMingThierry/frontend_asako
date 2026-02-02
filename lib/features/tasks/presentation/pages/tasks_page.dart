import 'package:asako/core/config/app_route.dart';
import 'package:asako/features/auth/presentation/controllers/auth_controller.dart';
import 'package:asako/features/tasks/presentation/controllers/task_controller.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../widgets/task_tile.dart';
import '../widgets/task_filter_bar.dart';

class TasksPage extends StatefulWidget {
  const TasksPage({super.key});

  @override
  State<TasksPage> createState() => _TasksPageState();
}

class _TasksPageState extends State<TasksPage> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => context.read<TasksController>().loadTasks());
  }

  @override
  Widget build(BuildContext context) {
    final ctrl = context.watch<TasksController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text("My Tasks"),
        actions: [
          IconButton(
            onPressed: () => Navigator.pushNamed(context, AppRoutes.profile),
            icon: const Icon(Icons.person),
          ),
          IconButton(
            onPressed: () => Navigator.pushNamed(context, AppRoutes.settings),
            icon: const Icon(Icons.settings),
          ),
          IconButton(
            onPressed: () async {
              await context.read<AuthController>().logout();
              if (!context.mounted) return;
              Navigator.pushNamedAndRemoveUntil(context, AppRoutes.login, (r) => false);
            },
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: Column(
        children: [
          const TaskFilterBar(),
          Expanded(
            child: RefreshIndicator(
              onRefresh: () => ctrl.loadTasks(),
              child: ctrl.isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : ctrl.error != null
                      ? Center(child: Text(ctrl.error!))
                      : ListView.builder(
                          itemCount: ctrl.tasks.length,
                          itemBuilder: (_, i) {
                            final t = ctrl.tasks[i];
                            return TaskTile(
                              task: t,
                              onEdit: () => Navigator.pushNamed(
                                context,
                                AppRoutes.taskForm,
                                arguments: t,
                              ),
                              onDelete: () => ctrl.removeTask(t.id),
                            );
                          },
                        ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.pushNamed(context, AppRoutes.taskForm),
        child: const Icon(Icons.add),
      ),
    );
  }
}
