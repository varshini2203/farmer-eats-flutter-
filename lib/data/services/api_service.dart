import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = "https://sowlab.com/assignment";

  // 1. LOGIN
  static Future<Map<String, dynamic>> login(String email, String password) async {
    final response = await http.post(
      Uri.parse("$baseUrl/user/login"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "email": email,
        "password": password,
        "role": "farmer",
        "device_token": "0imfnc8mVLWwsAawjYr4Rx-Af50DDqtlx",
        "type": "email",
        "social_id": "0imfnc8mVLWwsAawjYr4Rx-Af50DDqtlx"
      }),
    );
    return jsonDecode(response.body);
  }

  // 2. REGISTER (Multipart for the PDF proof)
  static Future<http.StreamedResponse> register(Map<String, dynamic> data, String filePath) async {
    var request = http.MultipartRequest('POST', Uri.parse("$baseUrl/user/register"));

    // Add text fields
    request.fields.addAll({
      "full_name": data['full_name'],
      "email": data['email'],
      "phone": data['phone'],
      "password": data['password'],
      "role": "farmer",
      "business_name": data['business_name'],
      "informal_name": data['informal_name'],
      "address": data['address'],
      "city": data['city'],
      "state": data['state'],
      "zip_code": data['zip_code'].toString(),
      "device_token": "0imfnc8mVLWwsAawjYr4Rx-Af50DDqtlx",
      "type": "email",
      "business_hours": jsonEncode(data['business_hours']),
    });

    // Add the File (Registration Proof)
    request.files.add(await http.MultipartFile.fromPath('registration_proof', filePath));

    return await request.send();
  }

  // 3. FORGOT PASSWORD
  static Future<Map<String, dynamic>> forgotPassword(String mobile) async {
    final response = await http.post(
      Uri.parse("$baseUrl/user/forgot-password"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"mobile": mobile}),
    );
    return jsonDecode(response.body);
  }

  // 4. VERIFY OTP
  static Future<Map<String, dynamic>> verifyOtp(String otp) async {
    final response = await http.post(
      Uri.parse("$baseUrl/user/verify-otp"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"otp": otp}),
    );
    return jsonDecode(response.body);
  }
}