import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'login_state.dart';

class LoginForgotPage extends StatelessWidget {
  final VoidCallback onBack;
  final VoidCallback onSendOtp; // 1. Added this callback
  final LoginData sharedData;

  const LoginForgotPage({
    super.key,
    required this.onBack,
    required this.onSendOtp, // 2. Required here
    required this.sharedData
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(30.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("FarmerEats", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 80),
          Text("Forgot Password?", style: GoogleFonts.bebasNeue(fontSize: 36, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          Row(
            children: [
              const Text("Remember your password? "),
              GestureDetector(
                onTap: onBack,
                child: const Text("Login",
                    style: TextStyle(color: Color(0xFFD5715B), fontWeight: FontWeight.bold)
                ),
              ),
            ],
          ),
          const SizedBox(height: 40),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            decoration: BoxDecoration(color: const Color(0xFFF1F1F1), borderRadius: BorderRadius.circular(12)),
            child: const TextField(
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(
                icon: Icon(Icons.phone_outlined, color: Colors.black),
                hintText: "Phone Number",
                border: InputBorder.none,
              ),
            ),
          ),
          const SizedBox(height: 30),
          SizedBox(
            width: double.infinity,
            height: 55,
            child: ElevatedButton(
              onPressed: () {
                // 3. Show message AND trigger the navigation
                ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("OTP Sent to your phone"))
                );
                onSendOtp();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFD5715B),
                shape: const StadiumBorder(),
                elevation: 0,
              ),
              child: const Text("Send Code", style: TextStyle(color: Colors.white, fontSize: 18)),
            ),
          ),
        ],
      ),
    );
  }
}