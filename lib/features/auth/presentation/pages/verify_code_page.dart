import 'package:asako/core/config/app_route.dart';
import 'package:asako/features/auth/presentation/controllers/auth_controller.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class VerifyCodePage extends StatefulWidget {
  const VerifyCodePage({super.key});

  @override
  State<VerifyCodePage> createState() => _VerifyCodePageState();
}

class _VerifyCodePageState extends State<VerifyCodePage> {
  
  final codeCtrl = TextEditingController();

  @override
  void dispose() {
    codeCtrl.dispose();
    super.dispose();
  }

  Future<void> _verify(String email) async {
    final auth = context.read<AuthController>();
    try {
      await auth.api.verifyCode(email: email, code: codeCtrl.text.trim());
      if (!mounted) return;
      Navigator.pushNamed(context, AppRoutes.reset, arguments: {"email": email, "code": codeCtrl.text.trim()});
    } catch (_) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Code invalide.")));
    }
  }

  @override
  Widget build(BuildContext context) {
    final email = (ModalRoute.of(context)?.settings.arguments as String?) ?? "";

    return Scaffold(
      appBar: AppBar(title: const Text("Vérifier code")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text("Email: $email"),
            const SizedBox(height: 12),
            TextField(controller: codeCtrl, decoration: const InputDecoration(labelText: "Code")),
            const SizedBox(height: 16),
            SizedBox(width: double.infinity, child: ElevatedButton(onPressed: () => _verify(email), child: const Text("Vérifier"))),
          ],
        ),
      ),
    );
  }
}
