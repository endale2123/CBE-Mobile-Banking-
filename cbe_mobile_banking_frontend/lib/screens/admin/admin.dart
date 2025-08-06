import 'package:flutter/material.dart';
import 'create_user_page.dart';
import 'read_user_page.dart';
import 'update_user_page.dart';
import 'delete_user_page.dart';
import 'reset_password_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'User Management',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  void _handleAction(String action) {
    print('$action User clicked');
    // You can navigate to new pages or call APIs here
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('User Management Home'),
        centerTitle: true,

        backgroundColor: Color.fromARGB(255, 199, 2, 146),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20.0),

        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 20,
          mainAxisSpacing: 20,

          children: [
            _buildActionButton(
              icon: Icons.person_add,
              label: 'Create User',
              color: Colors.white,

              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const CreateUserPage(),
                  ),
                );
              },
            ),
            _buildActionButton(
              icon: Icons.list,
              label: 'Read User',
              color: Colors.white,
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const ReadUserPage()),
                );
              },
            ),
            _buildActionButton(
              icon: Icons.edit,
              label: 'Update User',
              color: Colors.white,
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const UpdateUserPage(),
                  ),
                );
              },
            ),
            _buildActionButton(
              icon: Icons.delete,
              label: 'Delete User',
              color: Colors.white,
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const DeleteUserPage(),
                  ),
                );
              },
            ),
            _buildActionButton(
              icon: Icons.reset_tv,
              label: 'Reset password',
              color: Colors.white,
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ResetPasswordPage(),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onPressed,
  }) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        padding: const EdgeInsets.all(30),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      onPressed: onPressed,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(height: 30),
          Icon(icon, size: 40, color: Color.fromARGB(255, 199, 2, 146)),
          const SizedBox(height: 10),
          Text(
            label,
            style: const TextStyle(
              fontSize: 16,
              color: Color.fromARGB(255, 199, 2, 146),
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
