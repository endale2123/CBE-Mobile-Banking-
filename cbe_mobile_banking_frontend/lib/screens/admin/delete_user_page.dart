import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class DeleteUserPage extends StatefulWidget {
  const DeleteUserPage({super.key});

  @override
  State<DeleteUserPage> createState() => _DeleteUserPageState();
}

class _DeleteUserPageState extends State<DeleteUserPage> {
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController idController = TextEditingController();
  final TextEditingController gmailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  Map<String, dynamic>? user;
  bool isLoading = false;
  String? errorMessage;

  final String baseUrl =
      'http://localhost:3000'; // Replace with your IP if needed

  Future<void> fetchUser(String username) async {
    setState(() {
      isLoading = true;
      errorMessage = null;
      user = null;
    });

    try {
      final response = await http.get(Uri.parse('$baseUrl/users/$username'));

      if (response.statusCode == 200) {
        final responseData = json.decode(response.body);
        setState(() {
          user = responseData['data']; // Adjusted for backend JSON structure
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
      setState(() => isLoading = false);
    }
  }

  Future<void> deleteUser(String username) async {
    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      final response = await http.delete(Uri.parse('$baseUrl/users/$username'));

      if (response.statusCode == 200) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('User deleted successfully')),
        );
        setState(() => user = null);
      } else {
        setState(() {
          errorMessage = 'Failed to delete user';
        });
      }
    } catch (e) {
      setState(() {
        errorMessage = 'Error: $e';
      });
    } finally {
      setState(() => isLoading = false);
    }
  }

  void _clearFields() {
    usernameController.clear();
    nameController.clear();
    idController.clear();
    gmailController.clear();
    passwordController.clear();
  }

  Widget _buildUserCard(Map<String, dynamic> userData) {
    return Card(
      child: ListTile(
        leading: const Icon(Icons.person),
        title: Text(userData['name'] ?? 'No Name'),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Username: ${userData['username']}'),
            Text('ID: ${userData['id']}'),
            Text('Gmail: ${userData['gmail']}'),
          ],
        ),
        trailing: IconButton(
          icon: const Icon(Icons.delete, color: Colors.red),
          onPressed: () {
            _confirmDelete(userData['username']);
          },
        ),
      ),
    );
  }

  void _confirmDelete(String username) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Confirm Deletion'),
        content: Text('Are you sure you want to delete "$username"?'),
        actions: [
          TextButton(
            child: const Text('Cancel'),
            onPressed: () => Navigator.pop(context),
          ),
          ElevatedButton(
            child: const Text('Delete'),
            onPressed: () {
              Navigator.pop(context);
              deleteUser(username);
            },
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Delete User'),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 199, 2, 146),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            TextField(
              controller: usernameController,
              decoration: InputDecoration(
                hintText: 'Enter username',
                suffixIcon: IconButton(
                  icon: const Icon(Icons.search),
                  onPressed: () => fetchUser(usernameController.text.trim()),
                ),
                border: const OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            if (isLoading)
              const Center(child: CircularProgressIndicator())
            else if (errorMessage != null)
              Text(errorMessage!, style: const TextStyle(color: Colors.red))
            else if (user != null)
              _buildUserCard(user!),
          ],
        ),
      ),
    );
  }
}
