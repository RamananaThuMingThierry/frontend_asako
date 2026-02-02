import 'package:asako/core/config/app_route.dart';
import 'package:asako/core/network/dio_client.dart';
import 'package:asako/core/storage/secure_storage_service.dart';
import 'package:asako/features/auth/data/api/api_auth.dart';
import 'package:asako/features/auth/presentation/controllers/auth_controller.dart';
import 'package:asako/features/auth/presentation/pages/forgot_password_page.dart';
import 'package:asako/features/auth/presentation/pages/login_page.dart';
import 'package:asako/features/auth/presentation/pages/register_page.dart';
import 'package:asako/features/auth/presentation/pages/reset_password_page.dart';
import 'package:asako/features/auth/presentation/pages/verify_code_page.dart';
import 'package:asako/features/profile/presentation/pages/profile_page.dart';
import 'package:asako/features/settings/presentation/pages/settings_page.dart';
import 'package:asako/features/splash/presentation/spash_page.dart';
import 'package:asako/features/tasks/data/datasources/tasks_api.dart';
import 'package:asako/features/tasks/presentation/controllers/task_controller.dart';
import 'package:asako/features/tasks/presentation/pages/task_form_page.dart';
import 'package:asako/features/tasks/presentation/pages/tasks_page.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';


void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final storage = SecureStorageService();
    final dioClient = DioClient(storage: storage);

    return MultiProvider(
      providers: [
        Provider.value(value: storage),
        Provider.value(value: dioClient),

        Provider(create: (_) => AuthApi(dioClient)),
        ChangeNotifierProvider(create: (ctx) => AuthController(
          api: ctx.read<AuthApi>(),
          storage: storage,
        )),

        Provider(create: (_) => TasksApi(dioClient)),
        ChangeNotifierProvider(create: (ctx) => TasksController(api: ctx.read<TasksApi>())),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        initialRoute: AppRoutes.splash,
        routes: {
          AppRoutes.splash: (_) => const SplashPage(),
          AppRoutes.login: (_) => const LoginPage(),
          AppRoutes.register: (_) => const RegisterPage(),
          AppRoutes.forgot: (_) => const ForgotPasswordPage(),
          AppRoutes.verify: (_) => const VerifyCodePage(),
          AppRoutes.reset: (_) => const ResetPasswordPage(),

          AppRoutes.home: (_) => const TasksPage(),
          AppRoutes.taskForm: (_) => const TaskFormPage(),

          AppRoutes.profile: (_) => const ProfilePage(),
          AppRoutes.settings: (_) => const SettingsPage(),
        },
      ),
    );
  }
}
