import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class UpdateUserPage extends StatefulWidget {
  const UpdateUserPage({super.key});

  @override
  State<UpdateUserPage> createState() => _UpdateUserPageState();
}

class _UpdateUserPageState extends State<UpdateUserPage> {
  final TextEditingController usernameSearchController =
      TextEditingController();

  final TextEditingController nameController = TextEditingController();
  final TextEditingController idController = TextEditingController();
  final TextEditingController gmailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController usernameController = TextEditingController();

  bool isLoading = false;
  bool userLoaded = false;
  String? errorMessage;

  final String baseUrl = 'http://localhost:3000'; // Adjust as needed

  Future<void> fetchUser(String username) async {
    setState(() {
      isLoading = true;
      errorMessage = null;
      userLoaded = false;
    });

    try {
      final response = await http.get(Uri.parse('$baseUrl/users/$username'));

      if (response.statusCode == 200) {
        final responseData = json.decode(response.body);
        final user = responseData['data'];

        nameController.text = user['name'];
        idController.text = user['id'].toString();
        gmailController.text = user['gmail'];
        passwordController.text = ''; // do not prefill password

        setState(() {
          userLoaded = true;
        });
      } else if (response.statusCode == 404) {
        setState(() {
          errorMessage = 'User not found';
        });
      } else {
        setState(() {
          errorMessage = 'Failed to fetch user';
        });
      }
    } catch (e) {
      setState(() {
        errorMessage = 'Error: $e';
      });
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  Future<void> updateUser(String username) async {
    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      // Parse id to int as backend expects integer
      int? id = int.tryParse(idController.text);
      if (id == null) {
        setState(() {
          errorMessage = 'ID must be a valid integer';
          isLoading = false;
        });
        return;
      }

      final response = await http.put(
        Uri.parse('$baseUrl/users/$username'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({
          'name': nameController.text,
          'id': id,
          'gmail': gmailController.text,
          'password': passwordController.text,
        }),
      );

      if (response.statusCode == 200) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('User updated successfully')),
        );
      } else {
        setState(() {
          errorMessage = 'Failed to update user';
        });
      }
    } catch (e) {
      setState(() {
        errorMessage = 'Error: $e';
      });
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  void _clearFields() {
    nameController.clear();
    usernameController.clear();
    idController.clear();
    gmailController.clear();
    passwordController.clear();
  }

  Widget _buildInput(
    String label,
    TextEditingController controller, {
    bool obscure = false,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: TextField(
        controller: controller,
        obscureText: obscure,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Update User'),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 199, 2, 146),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            TextField(
              controller: usernameSearchController,
              decoration: InputDecoration(
                hintText: 'Enter username to search',
                suffixIcon: IconButton(
                  icon: const Icon(Icons.search),
                  onPressed: () {
                    fetchUser(usernameSearchController.text.trim());
                  },
                ),
                border: const OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            if (isLoading)
              const Center(child: CircularProgressIndicator())
            else if (errorMessage != null)
              Text(errorMessage!, style: const TextStyle(color: Colors.red))
            else if (userLoaded)
              Column(
                children: [
                  _buildInput('Name', nameController),
                  _buildInput('ID', idController),
                  _buildInput('Gmail', gmailController),
                  _buildInput('Password', passwordController, obscure: true),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {
                      updateUser(usernameSearchController.text.trim());
                    },
                    child: const Text('Update User'),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
