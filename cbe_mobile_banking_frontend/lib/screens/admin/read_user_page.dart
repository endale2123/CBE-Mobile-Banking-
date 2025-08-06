import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class ReadUserPage extends StatefulWidget {
  const ReadUserPage({super.key});

  @override
  State<ReadUserPage> createState() => _ReadUserPageState();
}

class _ReadUserPageState extends State<ReadUserPage> {
  final TextEditingController searchController = TextEditingController();
  List<dynamic> users = [];
  bool isLoading = false;
  String? errorMessage;

  final String baseUrl =
      'http://localhost:3000'; // Replace with your IP if needed

  Future<void> fetchAllUsers() async {
    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      final response = await http.get(Uri.parse('$baseUrl/users'));

      if (response.statusCode == 200) {
        final result = json.decode(response.body);
        setState(() => users = result['data']);
      } else {
        setState(() => errorMessage = 'Failed to fetch users.');
      }
    } catch (e) {
      setState(() => errorMessage = 'Error: $e');
    } finally {
      setState(() => isLoading = false);
    }
  }

  Future<void> fetchUserByUsername(String username) async {
    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      final response = await http.get(Uri.parse('$baseUrl/users/$username'));

      if (response.statusCode == 200) {
        final result = json.decode(response.body);
        setState(() => users = [result['data']]);
      } else if (response.statusCode == 404) {
        setState(() => errorMessage = 'User not found');
      } else {
        setState(() => errorMessage = 'Failed to fetch user.');
      }
    } catch (e) {
      setState(() => errorMessage = 'Error: $e');
    } finally {
      setState(() => isLoading = false);
    }
  }

  void handleSearch() {
    final username = searchController.text.trim();
    if (username.isEmpty) {
      fetchAllUsers();
    } else {
      fetchUserByUsername(username);
    }
  }

  @override
  void initState() {
    super.initState();
    fetchAllUsers();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Read User'),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 199, 2, 146),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: searchController,
              decoration: InputDecoration(
                hintText: 'Enter username or leave blank for all users',
                suffixIcon: IconButton(
                  icon: const Icon(Icons.search),
                  onPressed: handleSearch,
                ),
                border: const OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            if (isLoading)
              const CircularProgressIndicator()
            else if (errorMessage != null)
              Text(errorMessage!, style: const TextStyle(color: Colors.red))
            else if (users.isEmpty)
              const Text('No users found')
            else
              Expanded(
                child: ListView.builder(
                  itemCount: users.length,
                  itemBuilder: (context, index) {
                    final user = users[index];
                    return Card(
                      child: ListTile(
                        leading: const Icon(Icons.person),
                        title: Text(user['name'] ?? 'No name'),
                        subtitle: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Username: ${user['username']}'),
                            Text('Gmail: ${user['gmail']}'),
                            Text('ID: ${user['id']}'),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}
