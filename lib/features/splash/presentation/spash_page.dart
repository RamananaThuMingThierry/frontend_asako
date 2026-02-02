import 'package:asako/core/config/app_route.dart';
import 'package:asako/features/auth/presentation/controllers/auth_controller.dart';
import 'package:asako/features/tasks/presentation/controllers/task_controller.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    _go();
  }

  Future<void> _go() async {
    await Future.delayed(const Duration(milliseconds: 600));

    final auth = context.read<AuthController>();

    final ok = await auth.tryRestoreSession();

    if (!mounted) return;

    if (ok) {
      await context.read<TasksController>().loadTasks();
      if (!mounted) return;
      Navigator.pushReplacementNamed(context, AppRoutes.home);
    } else {
      Navigator.pushReplacementNamed(context, AppRoutes.login);
    }
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: CircularProgressIndicator()),
    );
  }
}
