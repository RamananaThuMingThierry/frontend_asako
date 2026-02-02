import 'package:asako/features/auth/presentation/controllers/auth_controller.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthController>();
    final u = auth.user;

    return Scaffold(
      appBar: AppBar(title: const Text("Profile")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: u == null
            ? const Text("No user")
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Name: ${u.name}"),
                  const SizedBox(height: 8),
                  Text("Email: ${u.email}"),
                  const SizedBox(height: 8),
                  Text("Contact: ${u.contact}"),
                  const SizedBox(height: 8),
                  Text("Avatar: ${u.avatar ?? 'none'}"),
                ],
              ),
      ),
    );
  }
}
