import 'package:asako/core/config/app_route.dart';
import 'package:asako/features/auth/presentation/controllers/auth_controller.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ResetPasswordPage extends StatefulWidget {
  const ResetPasswordPage({super.key});

  @override
  State<ResetPasswordPage> createState() => _ResetPasswordPageState();
}

class _ResetPasswordPageState extends State<ResetPasswordPage> {
  final passCtrl = TextEditingController();

  @override
  void dispose() {
    passCtrl.dispose();
    super.dispose();
  }

  Future<void> _reset(String email, String code) async {
    final auth = context.read<AuthController>();
    try {
      await auth.api.resetPassword(email: email, code: code, newPassword: passCtrl.text);
      if (!mounted) return;
      Navigator.pushNamedAndRemoveUntil(context, AppRoutes.login, (r) => false);
    } catch (_) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Erreur reset.")));
    }
  }

  @override
  Widget build(BuildContext context) {
    final args = (ModalRoute.of(context)?.settings.arguments as Map?) ?? {};
    final email = args["email"] ?? "";
    final code = args["code"] ?? "";

    return Scaffold(
      appBar: AppBar(title: const Text("Reset password")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text("Email: $email"),
            const SizedBox(height: 12),
            TextField(controller: passCtrl, obscureText: true, decoration: const InputDecoration(labelText: "Nouveau mot de passe")),
            const SizedBox(height: 16),
            SizedBox(width: double.infinity, child: ElevatedButton(onPressed: () => _reset(email, code), child: const Text("Changer"))),
          ],
        ),
      ),
    );
  }
}
