import 'dart:async';
import 'package:flutter/material.dart';
import 'onboarding_screen.dart'; // Ensure this points to your onboarding file

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // Standard 3-second delay before moving to Onboarding
    Timer(const Duration(seconds: 3), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const OnboardingScreen()),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Using a Hero widget makes the transition to onboarding smoother
            Hero(
              tag: 'logo',
              child: Image.asset(
                'assets/images/logo.png', // Ensure your logo is in the assets folder
                width: 150,
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              "FarmerEats",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }
}