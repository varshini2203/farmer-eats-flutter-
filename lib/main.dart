import 'package:flutter/material.dart';
// ADD THIS IMPORT:
import 'screens/onboarding_screen.dart';
import 'screens/splash_screen.dart';
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'FarmerEats',
      theme: ThemeData(primarySwatch: Colors.orange),
      home: const SplashScreen(), // Set this as the start
    );
  }
}