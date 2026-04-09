import 'package:flutter/material.dart';

// REUSABLE TEXT INPUT for visual consistency in image_4.png
class LoginTextField extends StatelessWidget {
  final String hint;
  final IconData? icon; // Optional
  final bool obscureText;
  final TextEditingController? controller;
  final VoidCallback? onTrailingTap; // For "Forgot?" button

  const LoginTextField({
    Key? key,
    required this.hint,
    this.icon,
    this.obscureText = false,
    this.controller,
    this.onTrailingTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F1F1), // Matching soft grey input background
        borderRadius: BorderRadius.circular(12),
      ),
      child: TextField(
        controller: controller,
        obscureText: obscureText,
        decoration: InputDecoration(
          prefixIcon: icon != null ? Icon(icon, size: 20, color: Colors.black87) : null,
          hintText: hint,
          hintStyle: const TextStyle(color: Colors.grey, fontSize: 14),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),

          // Added functionality for "Forgot?"
          suffixIcon: onTrailingTap != null
              ? TextButton(
            onPressed: onTrailingTap,
            child: const Text("Forgot?", style: TextStyle(color: Color(0xFFD5715B))),
          )
              : null,
        ),
      ),
    );
  }
}