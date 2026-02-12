import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  // static const String baseUrl = "http://localhost:5000/api/user";
  static const String baseUrl = "http://10.0.2.2:5000/api/user";
  // static const String baseUrl = "http://192.168.100.6:5000/api/user";

  static Future<Map<String, dynamic>> login(
      String email, String password) async {
    final res = await http.post(
      Uri.parse("$baseUrl/login"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "email": email,
        "password": password,
      }),
    );

    return jsonDecode(res.body);
  }

  static Future<Map<String, dynamic>> register(
      String email, String password, String name, String noPhone) async {
    final res = await http.post(
      Uri.parse("$baseUrl/register"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "email": email,
        "password": password,
        "name": name,
        "no_phone": noPhone,
      }),
    );

    return jsonDecode(res.body);
  }

  static Future<Map<String, dynamic>> forgotPassword(String email) async {
    final res = await http.post(
      Uri.parse("$baseUrl/forgotPassword"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "email": email,
      }),
    );

    return jsonDecode(res.body);
  }

  static Future<Map<String, dynamic>> resetPassword(
      String password, String confirmPassword, String otp) async {
    final res = await http.post(
      Uri.parse("$baseUrl/resetPassword"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "password": password,
        "confirmPassword": confirmPassword,
        "otp": int.parse(otp),
      }),
    );

    return jsonDecode(res.body);
  }
}
