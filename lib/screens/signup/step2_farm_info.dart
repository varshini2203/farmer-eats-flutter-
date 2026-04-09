import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../login/login_flow.dart'; // Import for login redirect
import '../login/login_state.dart';

class Step2FarmInfo extends StatelessWidget {
  final VoidCallback onContinue;
  final VoidCallback onBack;
  final LoginData sharedData;
  const Step2FarmInfo({Key? key, required this.onContinue, required this.onBack, required this.sharedData}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 30.0, vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("FarmerEats", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 30),
          const Text("Signup 2 of 4", style: TextStyle(color: Colors.grey)),
          Text("Farm Info", style: GoogleFonts.bebasNeue(fontSize: 35, fontWeight: FontWeight.bold)),
          const SizedBox(height: 30),

          _buildInput("Business Name", Icons.storefront),
          _buildInput("Informal Name", Icons.tag_faces_outlined),
          _buildInput("Street Address", Icons.home_outlined),
          _buildInput("City", Icons.location_city_outlined),

          Row(
            children: [
              Expanded(child: _buildInput("State", Icons.map_outlined)),
              const SizedBox(width: 15),
              Expanded(child: _buildInput("Zipcode", Icons.pin_drop_outlined)),
            ],
          ),

          const SizedBox(height: 10),
          // REDIRECT TO LOGIN
          GestureDetector(
            onTap: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const LoginFlowController()),
              );
            },
            child: const Text("Login", style: TextStyle(decoration: TextDecoration.underline)),
          ),

          const SizedBox(height: 40),
          Row(
            children: [
              IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: onBack,
              ),
              const Spacer(),
              ElevatedButton(
                onPressed: onContinue,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFD5715B),
                  padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                  shape: const StadiumBorder(),
                  elevation: 0,
                ),
                child: const Text("Continue", style: TextStyle(color: Colors.white)),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildInput(String hint, IconData icon) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F1F1), // Correct light grey
        borderRadius: BorderRadius.circular(12),
      ),
      child: TextField(
        decoration: InputDecoration(
          prefixIcon: Icon(icon, size: 20, color: Colors.black87),
          hintText: hint,
          hintStyle: const TextStyle(color: Colors.grey, fontSize: 14),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 18),
        ),
      ),
    );
  }
}