import 'package:farmereats/screens/login/login_flow.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
// Ensure this matches your actual signup flow file path
import './signup/signup_flow.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({Key? key}) : super(key: key);

  @override
  _OnboardingScreenState createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<Map<String, dynamic>> onboardingData = [
    {
      "title": "Quality",
      "description": "Sell your farm fresh products directly to consumers, cutting out the middleman and reducing emissions of the global supply chain.",
      "color": const Color(0xFF5EA25F),
      "image": "assets/images/quality.png"
    },
    {
      "title": "Convenient",
      "description": "Our team of delivery drivers will make sure your orders are picked up on time and promptly delivered to your customers.",
      "color": const Color(0xFFD5715B),
      "image": "assets/images/convenient.png"
    },
    {
      "title": "Local",
      "description": "We love the earth and know you do too! Join us in reducing our local carbon footprint one order at a time.",
      "color": const Color(0xFFF8C569),
      "image": "assets/images/local.png"
    },
  ];

  void _navigateToSignup() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const SignupFlow()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Expanded(
            child: PageView.builder(
              controller: _pageController,
              onPageChanged: (index) => setState(() => _currentPage = index),
              itemCount: onboardingData.length,
              itemBuilder: (context, index) => _buildPage(onboardingData[index]),
            ),
          ),
          _buildBottomSection(),
        ],
      ),
    );
  }

  Widget _buildPage(Map<String, dynamic> data) {
    return Column(
      children: [
        // Top Image Container (Reduced to 50% height to prevent overflow)
        Container(
          height: MediaQuery.of(context).size.height * 0.50,
          width: double.infinity,
          decoration: BoxDecoration(
            color: data['color'],
            borderRadius: const BorderRadius.only(
              bottomLeft: Radius.circular(30),
              bottomRight: Radius.circular(30),
            ),
          ),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(40.0),
              child: Image.asset(data['image'], fit: BoxFit.contain),
            ),
          ),
        ),
        // Scrollable Text Content
        Expanded(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(40, 30, 40, 10),
              child: Column(
                children: [
                  Text(
                    data['title'],
                    style: GoogleFonts.bebasNeue(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.2,
                    ),
                  ),
                  const SizedBox(height: 15),
                  Text(
                    data['description'],
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 14,
                      height: 1.5,
                      color: Colors.black.withOpacity(0.7),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildBottomSection() {
    return Container(
      padding: const EdgeInsets.only(bottom: 30),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(3, (index) => _buildDot(index)),
          ),
          const SizedBox(height: 30),
          SizedBox(
            width: 220,
            height: 55,
            child: ElevatedButton(
              onPressed: _navigateToSignup,
              style: ElevatedButton.styleFrom(
                backgroundColor: onboardingData[_currentPage]['color'],
                shape: const StadiumBorder(),
                elevation: 0,
              ),
              child: const Text(
                "Join the movement!",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
          ),
          const SizedBox(height: 15),
          GestureDetector(
            onTap: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const LoginFlowController()),
              );
            },
            child: const Text(
              "Login",
              style: TextStyle(
                decoration: TextDecoration.underline,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDot(int index) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      margin: const EdgeInsets.symmetric(horizontal: 4),
      height: 6,
      width: _currentPage == index ? 18 : 6,
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(10),
      ),
    );
  }
}