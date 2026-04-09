import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'login_widgets.dart';
import 'login_state.dart';

class LoginResetPage extends StatelessWidget {
  final LoginData sharedData;
  final VoidCallback onComplete;
  final VoidCallback onLoginTap;

  const LoginResetPage({
    Key? key,
    required this.sharedData,
    required this.onComplete,
    required this.onLoginTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(30.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("FarmerEats", style: GoogleFonts.poppins(fontSize: 16)),
          const SizedBox(height: 80),
          Text("Reset Password", style: GoogleFonts.bebasNeue(fontSize: 36)),
          const SizedBox(height: 10),
          GestureDetector(
            onTap: onLoginTap,
            child: const Text("Remember your password? Login", style: TextStyle(color: Color(0xFFD5715B))),
          ),
          const SizedBox(height: 40),
          const LoginTextField(hint: "New Password", icon: Icons.lock_outline, obscureText: true),
          const LoginTextField(hint: "Confirm New Password", icon: Icons.lock_outline, obscureText: true),
          const SizedBox(height: 30),
          SizedBox(
            width: double.infinity,
            height: 55,
            child: ElevatedButton(
              onPressed: onComplete,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFD5715B),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
              ),
              child: const Text("Submit", style: TextStyle(color: Colors.white, fontSize: 18)),
            ),
          ),
        ],
      ),
    );
  }
}