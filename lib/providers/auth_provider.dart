import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import 'package:smk_product_app/config/env.dart';
import 'package:smk_product_app/models/user.dart';

class User {
  final String id;
  final String name;
  final String email;

  User({required this.id, required this.name, required this.email});
}

class AuthProvider extends ChangeNotifier {
  User? _currentUser;

  // Dummy database untuk menyimpan user yang terdaftar
  final List<Map<String, String>> _registeredUsers = [];

  User? get currentUser => _currentUser;
  bool get isAuthenticated => _currentUser != null;
// Login method
  Future<bool> login(String email, String password) async {
    // Simulasi delay network
    try {
      final response = await http.post(
        Uri.parse('${Env.baseUrl}/login'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'email': email,
          'password': password,
        }),
      );
      if (response.statusCode == 200) {
        print('Berhasil login');
        final ResponseLogin responseData = responseLoginFromJson(response.body);
        _currentUser = User(
          id: responseData.user.id.toString(),
          name: responseData.user.name,
          email: responseData.user.email,
        );
        final storage = FlutterSecureStorage();
        await storage.write(key: 'token', value: responseData.token);
        await storage.write(key: 'user', value: responseData.user.toString());
        return true;
      } else {
        print('error, gagal login');
        return false;
      }
    } catch (e) {
      print('error: $e');
      return false;
    }
  }

  // Register method
  Future<bool> register(String name, String email, String password, String confirm_password) async {
    // Simulasi delay network
    try {
      final response = await http.post(
        Uri.parse('${Env.baseUrl}/register'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'name': name,
          'email': email,
          'password': password,
          'confirm_password': confirm_password,
        }),
      );
      if (response.statusCode == 201) {
        print('Berhasil register');
        return true;
      } else {
        print('error, gagal register');
        return false;
      }
    } catch (e) {
      print('error: $e');
      return false;
    }
  }

  // Logout method
  void logout() {
    _currentUser = null;
    notifyListeners();
  }
}