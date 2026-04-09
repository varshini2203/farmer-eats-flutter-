import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class LoginOtpPage extends StatelessWidget {
  final VoidCallback onVerify;
  final VoidCallback onResend;

  const LoginOtpPage({super.key, required this.onVerify, required this.onResend});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(30.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("FarmerEats", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 80),
          Text("Verify OTP", style: GoogleFonts.bebasNeue(fontSize: 35)),
          const SizedBox(height: 10),
          const Text("Enter the code sent to your number", style: TextStyle(color: Colors.grey)),
          const SizedBox(height: 40),

          // Row of 6 boxes for OTP
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(6, (index) => _otpBox(context)),
          ),

          const SizedBox(height: 30),
          SizedBox(
            width: double.infinity,
            height: 55,
            child: ElevatedButton(
              onPressed: onVerify,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFD5715B),
                shape: const StadiumBorder(),
              ),
              child: const Text("Submit", style: TextStyle(color: Colors.white, fontSize: 18)),
            ),
          ),
          Center(
            child: TextButton(
              onPressed: onResend,
              child: const Text("Resend Code", style: TextStyle(decoration: TextDecoration.underline, color: Colors.black)),
            ),
          )
        ],
      ),
    );
  }

  Widget _otpBox(BuildContext context) {
    return Container(
      width: 45,
      height: 50,
      decoration: BoxDecoration(color: const Color(0xFFF1F1F1), borderRadius: BorderRadius.circular(10)),
      child: const TextField(
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        maxLength: 1,
        decoration: InputDecoration(border: InputBorder.none, counterText: ""),
      ),
    );
  }
}