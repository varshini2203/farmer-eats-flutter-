import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../login/login_flow.dart'; // Import to link the login redirect
import '../login/login_state.dart';

class Step1Welcome extends StatelessWidget {
  final VoidCallback onContinue;
  final LoginData sharedData;
// Update this constructor line:
  const Step1Welcome({Key? key, required this.onContinue, required this.sharedData}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("FarmerEats", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 30),
            const Text("Signup 1 of 4", style: TextStyle(color: Colors.grey)),
            Text("Welcome!", style: GoogleFonts.bebasNeue(fontSize: 35, fontWeight: FontWeight.bold)),
            const SizedBox(height: 25),

            // Social Icons Row - Matches Screenshot 2026-04-03 121544.png
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _socialBtn(FontAwesomeIcons.google, Colors.red),
                _socialBtn(FontAwesomeIcons.apple, Colors.black),
                _socialBtn(FontAwesomeIcons.facebook, Colors.blue),
              ],
            ),

            const Center(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 20),
                child: Text("or signup with", style: TextStyle(color: Colors.grey, fontSize: 12)),
              ),
            ),

            _input("Full Name", Icons.person_outline),
            _input("Email Address", Icons.alternate_email), // Fixed icon
            _input("Phone Number", Icons.phone_outlined),
            _input("Password", Icons.lock_outline, isPass: true),
            _input("Re-enter Password", Icons.lock_outline, isPass: true),

            const SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // REDIRECT TO LOGIN: Linked to LoginFlowController
                GestureDetector(
                  onTap: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => const LoginFlowController()),
                    );
                  },
                  child: const Text(
                      "Login",
                      style: TextStyle(decoration: TextDecoration.underline, fontWeight: FontWeight.w500)
                  ),
                ),
                ElevatedButton(
                  onPressed: onContinue,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFD5715B),
                    shape: const StadiumBorder(),
                    padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                    elevation: 0,
                  ),
                  child: const Text("Continue", style: TextStyle(color: Colors.white)),
                )
              ],
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _socialBtn(IconData icon, Color color) {
    return Container(
      width: 90, height: 50,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Icon(icon, color: color, size: 20),
    );
  }

  Widget _input(String h, IconData i, {bool isPass = false}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F1F1), // Soft grey background like Image_4.png
        borderRadius: BorderRadius.circular(12),
      ),
      child: TextField(
        obscureText: isPass,
        decoration: InputDecoration(
          prefixIcon: Icon(i, size: 20, color: Colors.black),
          hintText: h,
          hintStyle: const TextStyle(color: Colors.grey, fontSize: 14),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 18),
        ),
      ),
    );
  }
}