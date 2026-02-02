import 'package:asako/core/config/app_route.dart';
import 'package:asako/core/utils/config.dart';
import 'package:asako/features/auth/presentation/controllers/auth_controller.dart';
import 'package:asako/features/auth/presentation/widgets/input_text_filed.dart';
import 'package:asako/features/tasks/presentation/controllers/task_controller.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {

  final _formKey = GlobalKey<FormState>();

  final nameCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final contactCtrl = TextEditingController();
  final passCtrl = TextEditingController();
  final confirmPassCtrl = TextEditingController();
  bool obscureText = true;

  @override
  void dispose() {
    nameCtrl.dispose();
    emailCtrl.dispose();
    contactCtrl.dispose();
    passCtrl.dispose();
    confirmPassCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    FocusScope.of(context).unfocus();  
      
    final name = nameCtrl.text.trim();
    final email = emailCtrl.text.trim();
    final contact = contactCtrl.text.trim();
    final password = passCtrl.text;
    final confirmPassword = confirmPassCtrl.text;
    
    // ✅ Validation locale
    if (name.isEmpty || email.isEmpty || contact.isEmpty || password.isEmpty || confirmPassword.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Veuillez remplir tous les champs.")),
      );
      return;
    }
    
    final auth = context.read<AuthController>();
    final ok = await auth.register(
      nameCtrl.text.trim(),
      emailCtrl.text.trim(),
      contactCtrl.text.trim(),
      passCtrl.text,
    );

    if (!mounted) return;

    if (ok) {
      await context.read<TasksController>().loadTasks();
      if (!mounted) return;
      Navigator.pushReplacementNamed(context, AppRoutes.home);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(auth.error ?? "Erreur")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    Config.init(context);

    final auth = context.watch<AuthController>();

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                  inputTextField(controller: nameCtrl, label: "Nom", validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Veuillez entrer votre nom';
                    }
                    return null;
                  }),
                  Config.spaceSmall,
                  inputTextField(controller: emailCtrl, label: "Email", validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Veuillez entrer votre email';
                  }
                  return null;
                }),
                Config.spaceSmall,
                inputTextField(controller: contactCtrl, label: "Contact", validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Veuillez entrer votre contact';
                  }
                  return null;
                }),
                Config.spaceSmall,
                TextField(controller: contactCtrl, decoration: const InputDecoration(labelText: "Contact")),
                Config.spaceSmall,
                TextFormField(
                  controller: passCtrl,
                  obscureText: obscureText,
                  decoration: InputDecoration(
                    labelText: "Password",
                    suffixIcon: IconButton(
                      icon: Icon(obscureText ? Icons.visibility : Icons.visibility_off),
                      onPressed: () {
                        setState(() {
                          obscureText = !obscureText;
                        });
                      },
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter a password';
                    } else if (value.length < 6) {
                      return 'Password must be at least 6 characters long';
                    }
                    return null;
                  },
                ),
                Config.spaceSmall,
                TextFormField(
                  controller: confirmPassCtrl,
                  obscureText: true,
                  decoration: const InputDecoration(labelText: "Confirm Password"),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please confirm your password';
                    } else if (value != passCtrl.text) {
                      return 'Passwords do not match';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: auth.isLoading ? null : _submit,
                    child: auth.isLoading ? const CircularProgressIndicator() : const Text("Créer le compte"),
                  ),
                ),

                Config.spaceSmall,
                TextButton(
                  onPressed: () => Navigator.pushReplacementNamed(context, AppRoutes.login),
                  child: const Text("J'ai déjà un compte"),
                ),
              ],
            ),
          ),
        ),
      )
    );
  }
}
