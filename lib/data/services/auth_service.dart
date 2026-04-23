import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../../core/constants/api_constants.dart';

class AuthService {
  static const String _tokenKey = 'token';

  static Future<bool> login(String username, String password) async {
    // --- SIMULASI LOGIN LOKAL TANPA API ---
    if (username == "Acel" && password == "acel123") {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_tokenKey, "dummy-token-acel-123");
      return true;
    }
    // --- JIKA INGIN KEMBALI KE API, HAPUS BLOK DI ATAS DAN GUNAKAN BLOK DI BAWAH ---
    /*
    try {
      final response = await http.post(
        Uri.parse(ApiConstants.login),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "username": username,
          "password": password,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final token = data['token'];

        if (token != null) {
          final prefs = await SharedPreferences.getInstance();
          await prefs.setString(_tokenKey, token);
          return true;
        }
      }
      return false;
    } catch (e) {
      return false;
    }
    */
    return false;
  }

  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_tokenKey);
  }

  static Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_tokenKey);
  }

  static Future<bool> isLoggedIn() async {
    final token = await getToken();
    return token != null;
  }
}
