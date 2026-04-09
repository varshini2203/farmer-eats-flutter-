import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'login_state.dart';
import '../signup/signup_success.dart';

class LoginMainPage extends StatefulWidget {
  final LoginData sharedData;
  final VoidCallback onForgotTap;
  final VoidCallback onSignupTap; // FIXED: Added this definition

  const LoginMainPage({
    super.key,
    required this.sharedData,
    required this.onForgotTap,
    required this.onSignupTap, // FIXED: Added to constructor
  });

  @override
  State<LoginMainPage> createState() => _LoginMainPageState();
}

class _LoginMainPageState extends State<LoginMainPage> {
  bool _isLoading = false;

  void _handleLogin() async {
    setState(() => _isLoading = true);

    // Simulate a network request for your demo video
    await Future.delayed(const Duration(seconds: 1));

    if (!mounted) return;
    setState(() => _isLoading = false);

    // Navigate to the success page
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const SignupSuccess()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(30.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("FarmerEats", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 80),
          Text("Welcome back!", style: GoogleFonts.bebasNeue(fontSize: 35)),
          const SizedBox(height: 10),
          Row(
            children: [
              const Text("New here? ", style: TextStyle(color: Colors.grey)),
              // FIXED: Wrapped in GestureDetector to make it clickable
              GestureDetector(
                onTap: widget.onSignupTap,
                child: const Text(
                    "Create account",
                    style: TextStyle(
                      color: Color(0xFFD5715B),
                      fontWeight: FontWeight.bold,
                    )
                ),
              ),
            ],
          ),
          const SizedBox(height: 40),

          // Email Field
          _buildTextField(Icons.alternate_email, "Email Address"),
          const SizedBox(height: 15),

          // Password Field
          _buildTextField(Icons.lock_outline, "Password", isPassword: true),

          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: widget.onForgotTap,
              child: const Text("Forgot?", style: TextStyle(color: Color(0xFFD5715B))),
            ),
          ),
          const SizedBox(height: 20),

          // Login Button
          SizedBox(
            width: double.infinity,
            height: 55,
            child: ElevatedButton(
              onPressed: _isLoading ? null : _handleLogin,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFD5715B),
                shape: const StadiumBorder(),
                elevation: 0,
              ),
              child: _isLoading
                  ? const SizedBox(
                height: 20,
                width: 20,
                child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
              )
                  : const Text("Login", style: TextStyle(color: Colors.white, fontSize: 18)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTextField(IconData icon, String hint, {bool isPassword = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      decoration: BoxDecoration(color: const Color(0xFFF1F1F1), borderRadius: BorderRadius.circular(12)),
      child: TextField(
        obscureText: isPassword,
        decoration: InputDecoration(
          icon: Icon(icon, color: Colors.black),
          hintText: hint,
          border: InputBorder.none,
        ),
      ),
    );
  }
}