import 'package:flutter/material.dart';
import 'step1_welcome.dart';
import 'step2_farm_info.dart';
import 'step3_verification.dart';
import 'step4_hours.dart';
import 'signup_success.dart'; // Make sure this exists
import '../login/login_state.dart';

class SignupFlow extends StatefulWidget {
  const SignupFlow({super.key});

  @override
  State<SignupFlow> createState() => _SignupFlowState();
}

class _SignupFlowState extends State<SignupFlow> {
  int _step = 1;
  final LoginData _data = LoginData();

  void _next() => setState(() => _step++);
  void _back() => setState(() => _step--);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        // Using an AnimatedSwitcher makes the transitions look professional for the demo video
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          child: _buildStep(),
        ),
      ),
    );
  }

  Widget _buildStep() {
    switch (_step) {
      case 1:
        return Step1Welcome(key: const ValueKey(1), onContinue: _next, sharedData: _data);
      case 2:
        return Step2FarmInfo(key: const ValueKey(2), onContinue: _next, onBack: _back, sharedData: _data);
      case 3:
        return Step3Verification(key: const ValueKey(3), onContinue: _next, onBack: _back, sharedData: _data);
      case 4:
        return Step4Hours(key: const ValueKey(4), onBack: _back, sharedData: _data);
      default:
        return Step1Welcome(key: const ValueKey(0), onContinue: _next, sharedData: _data);
    }
  }
}