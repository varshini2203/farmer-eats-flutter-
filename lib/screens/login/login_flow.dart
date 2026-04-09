import 'package:flutter/material.dart';
import 'login_main.dart';
import 'login_forgot.dart';
import 'login_otp.dart';
import 'login_reset.dart';
import 'login_state.dart';
// Ensure this import points to your actual signup flow file
import '../signup/signup_flow.dart';

class LoginFlowController extends StatefulWidget {
  const LoginFlowController({super.key});

  @override
  State<LoginFlowController> createState() => _LoginFlowControllerState();
}

class _LoginFlowControllerState extends State<LoginFlowController> {
  final LoginData _data = LoginData();

  // Booleans to track the user's progress through the forgot password flow
  bool _isForgot = false;
  bool _isOtp = false;
  bool _isReset = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: _buildCurrentPage(),
      ),
    );
  }

  Widget _buildCurrentPage() {
    // 1. Show Reset Password Page (Final Step of Forgot Flow)
    if (_isReset) {
      return LoginResetPage(
        sharedData: _data,
        onLoginTap: () {
          setState(() {
            _isReset = false;
            _isForgot = false;
            _isOtp = false;
          });
        },
        onComplete: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Password changed successfully!")),
          );
          setState(() {
            _isReset = false;
            _isForgot = false;
            _isOtp = false;
          });
        },
      );
    }

    // 2. Show OTP page
    if (_isOtp) {
      return LoginOtpPage(
        onVerify: () {
          setState(() {
            _isOtp = false;
            _isReset = true;
          });
        },
        onResend: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("A new OTP has been sent.")),
          );
        },
      );
    }

    // 3. Show Forgot Password page
    if (_isForgot) {
      return LoginForgotPage(
        sharedData: _data,
        onBack: () => setState(() => _isForgot = false),
        onSendOtp: () => setState(() => _isOtp = true),
      );
    }

    // 4. Default: Show the Main Login Screen
    return LoginMainPage(
      sharedData: _data,
      onForgotTap: () => setState(() => _isForgot = true),
      onSignupTap: () {
        // Navigates to the Registration/Signup Flow
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const SignupFlow()),
        );
      },
    );
  }
}