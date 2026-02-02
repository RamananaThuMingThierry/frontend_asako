import 'package:flutter/material.dart';

TextFormField inputTextField({
  required TextEditingController controller,
  required String label,
  bool obscureText = false,
  String? Function(String?)? validator,
}) {
  return TextFormField(
    controller: controller,
    decoration: InputDecoration(
      labelText: label,
      border: const OutlineInputBorder(),
    ),
    validator: validator,
  );
}