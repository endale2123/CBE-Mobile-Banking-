import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class ResetPasswordPage extends StatefulWidget {
  const ResetPasswordPage({super.key});

  @override
  State<ResetPasswordPage> createState() => _ResetPasswordPageState();
}

class _ResetPasswordPageState extends State<ResetPasswordPage> {
  final TextEditingController usernameController = TextEditingController();
  final String baseUrl =
      'http://localhost:3000'; // change if using physical device

  bool isLoading = false;
  String? message;

  Future<void> resetPassword() async {
    final username = usernameController.text.trim();

    if (username.isEmpty) {
      setState(() => message = 'Username is required');
      return;
    }

    setState(() {
      isLoading = true;
      message = null;
    });

    try {
      final response = await http.put(
        Uri.parse('$baseUrl/users/reset-password/$username'),
        headers: {'Content-Type': 'application/json'},
      );

      final data = json.decode(response.body);

      setState(() {
        message = data['message'];
      });
    } catch (e) {
      setState(() => message = 'Error: $e');
    } finally {
      setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Reset Password'),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 199, 2, 146),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: usernameController,
              decoration: const InputDecoration(
                labelText: 'Username',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: isLoading ? null : resetPassword,

              child: isLoading
                  ? const CircularProgressIndicator(
                      backgroundColor: Color.fromARGB(255, 199, 2, 146),
                    )
                  : const Text('Reset Password'),
            ),
            const SizedBox(height: 20),
            if (message != null)
              Text(
                message!,
                style: TextStyle(
                  color: message!.contains('success')
                      ? Colors.green
                      : Colors.red,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
