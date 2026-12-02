import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../models/pengguna.dart';
import 'api_config.dart';

class AuthService {
  static const _kSesi = 'sesi_pengguna';

  static Future<Pengguna> login(String username, String password) async {
    final res = await http.post(
      Uri.parse('$baseUrl/login.php'),
      body: {'username': username, 'password': password},
    );
    final data = jsonDecode(res.body);
    if (data['sukses'] != true) {
      throw Exception(data['pesan'] ?? 'Login gagal');
    }
    final user = Pengguna.fromJson(data['pengguna']);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_kSesi, jsonEncode(user.toJson()));
    return user;
  }

  static Future<Pengguna?> sesiTersimpan() async {
    final prefs = await SharedPreferences.getInstance();
    final s = prefs.getString(_kSesi);
    if (s == null) return null;
    try {
      return Pengguna.fromJson(jsonDecode(s));
    } catch (_) {
      // Sesi lama tidak cocok, minta login ulang
      await prefs.remove(_kSesi);
      return null;
    }
  }

  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_kSesi);
  }
}