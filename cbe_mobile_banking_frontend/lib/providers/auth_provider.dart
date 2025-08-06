import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import '../services/api_service.dart';

class AuthProvider with ChangeNotifier {
  String? _token;
  String? _userId;
  bool _isAdmin = false;

  String? get token => _token;
  String? get userId => _userId;
  bool get isAdmin => _isAdmin;

  Future<void> register(
    String username,
    String email,
    String password,
    String pin,
  ) async {
    final response = await ApiService.register(username, email, password, pin);

    if (response.statusCode == 201) {
      final data = jsonDecode(response.body);
      _userId = data['userId'].toString();
      notifyListeners();

      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('userId', _userId!);
    } else {
      throw Exception('Registration failed');
    }
  }

  Future<void> loginWithPin(String pin) async {
    final prefs = await SharedPreferences.getInstance();
    final savedUserId = prefs.getString('userId');

    if (savedUserId == null) {
      throw Exception('No user found. Please register first.');
    }

    final response = await ApiService.loginWithPin(savedUserId, pin);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      _token = data['token'];
      _userId = savedUserId;

      await prefs.setString('token', _token!);

      // Check admin status
      await _checkAdminStatus();

      notifyListeners();
    } else {
      throw Exception('PIN login failed');
    }
  }

  Future<bool> tryAutoLogin() async {
    final prefs = await SharedPreferences.getInstance();

    if (!prefs.containsKey('token') || !prefs.containsKey('userId')) {
      return false;
    }

    _token = prefs.getString('token');
    _userId = prefs.getString('userId');

    await _checkAdminStatus();

    notifyListeners();
    return true;
  }

  Future<void> _checkAdminStatus() async {
    try {
      final response = await http.get(
        Uri.parse('${ApiService.baseUrl}/admin/check-admin'),
        headers: {'x-auth-token': _token!},
      );

      if (response.statusCode == 200) {
        _isAdmin = jsonDecode(response.body)['isAdmin'] == true;
      } else {
        _isAdmin = false;
      }
    } catch (e) {
      print('Error checking admin status: $e');
      _isAdmin = false;
    }
  }

  Future<void> logout() async {
    _token = null;
    _userId = null;
    _isAdmin = false;

    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('token');
    await prefs.remove('userId');
  }
}
