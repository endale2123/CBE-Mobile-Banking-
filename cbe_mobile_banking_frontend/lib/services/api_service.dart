import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = 'http://your-node-server-ip:3000/api/auth';

  static Future<http.Response> register(
    String username,
    String email,
    String password,
    String pin,
  ) async {
    return await http.post(
      Uri.parse('$baseUrl/register'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'username': username,
        'email': email,
        'password': password,
      }),
    );
  }

  static Future<http.Response> loginWithPin(String userId, String pin) async {
    return await http.post(
      Uri.parse('$baseUrl/login-with-pin'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'userId': userId, 'pin': pin}),
    );
  }

  // New admin/user management methods

  static Future<http.Response> getAllUsers(String token) async {
    return await http.get(
      Uri.parse('$baseUrl/admin/users'),
      headers: {'Content-Type': 'application/json', 'x-auth-token': token},
    );
  }

  static Future<http.Response> getUser(String token, String userId) async {
    return await http.get(
      Uri.parse('$baseUrl/admin/users/$userId'),
      headers: {'Content-Type': 'application/json', 'x-auth-token': token},
    );
  }

  static Future<http.Response> updateUser(
    String token,
    String userId,
    String username,
    String email,
  ) async {
    return await http.put(
      Uri.parse('$baseUrl/admin/users/$userId'),
      headers: {'Content-Type': 'application/json', 'x-auth-token': token},
      body: jsonEncode({'username': username, 'email': email}),
    );
  }

  static Future<http.Response> deleteUser(String token, String userId) async {
    return await http.delete(
      Uri.parse('$baseUrl/admin/users/$userId'),
      headers: {'Content-Type': 'application/json', 'x-auth-token': token},
    );
  }

  static Future<http.Response> makeAdmin(String token, String userId) async {
    return await http.post(
      Uri.parse('$baseUrl/admin/users/$userId/make-admin'),
      headers: {'Content-Type': 'application/json', 'x-auth-token': token},
    );
  }
}
