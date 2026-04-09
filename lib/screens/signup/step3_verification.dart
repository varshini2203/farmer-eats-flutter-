import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:file_picker/file_picker.dart';
import '../login/login_flow.dart';
import '../login/login_state.dart';

class Step3Verification extends StatefulWidget {
  final VoidCallback onContinue;
  final VoidCallback onBack;
  final LoginData sharedData;
  const Step3Verification({Key? key, required this.onContinue, required this.onBack, required this.sharedData}) : super(key: key);

  @override
  _Step3VerificationState createState() => _Step3VerificationState();
}

class _Step3VerificationState extends State<Step3Verification> {
  String? _fileName;

  void _pickFile() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles();
    if (result != null) {
      setState(() => _fileName = result.files.first.name);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(30.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("FarmerEats", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 30),
          const Text("Signup 3 of 4", style: TextStyle(color: Colors.grey)),
          Text("Verification", style: GoogleFonts.bebasNeue(fontSize: 35, fontWeight: FontWeight.bold)),
          const SizedBox(height: 15),
          const Text("Attach proof of Department of Agriculture registrations.", style: TextStyle(color: Colors.grey)),
          const SizedBox(height: 40),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(_fileName ?? "Attach proof of registration",
                    style: TextStyle(fontSize: 14, color: _fileName != null ? Colors.black : Colors.grey)),
              ),
              CircleAvatar(
                backgroundColor: const Color(0xFFD5715B),
                child: IconButton(
                  icon: const Icon(Icons.camera_alt, color: Colors.white, size: 20),
                  onPressed: _pickFile,
                ),
              )
            ],
          ),

          const SizedBox(height: 20),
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

          const Spacer(),
          Row(
            children: [
              IconButton(icon: const Icon(Icons.arrow_back), onPressed: widget.onBack),
              const Spacer(),
              ElevatedButton(
                onPressed: widget.onContinue,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFD5715B),
                  shape: const StadiumBorder(),
                  padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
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
}