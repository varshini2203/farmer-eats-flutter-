import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SignupSuccess extends StatelessWidget {
  const SignupSuccess({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Spacer(flex: 3),
            // The Green Check Icon
            const Icon(
              Icons.check_circle,
              color: Color(0xFF5DB075),
              size: 100,
            ),
            const SizedBox(height: 35),
            // Bold Headline
            Text(
              "You're all done!",
              style: GoogleFonts.poppins(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 20),
            // Subtext
            const Text(
              "Hang tight! We are currently reviewing your account and will follow up with you in 2-3 business days.",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.grey,
                fontSize: 14,
                height: 1.5,
              ),
            ),
            const Spacer(flex: 2),
            // The Pill-Shaped "Got it!" Button
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: () {
                  // Resets the navigation stack back to the very first page
                  Navigator.of(context).popUntil((route) => route.isFirst);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFD5715B),
                  shape: const StadiumBorder(),
                  elevation: 0,
                ),
                child: const Text(
                  "Got it!",
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}