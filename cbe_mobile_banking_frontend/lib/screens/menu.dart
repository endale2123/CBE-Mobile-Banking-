import 'package:cbe_mobile_banking/screens/login_page.dart';
import 'package:flutter/material.dart';
import 'dart:ui' show ImageFilter;
import 'package:flutter/services.dart';
import 'login_page.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;

    return Drawer(
      width: screenSize.width * 0.7,
      child: Column(
        children: [
          // Header with background image, logo and text
          SizedBox(
            height: 150,
            child: Stack(
              children: [
                // Background image with overlay and blur
                Container(
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: const AssetImage('images/world.png'),
                      fit: BoxFit.cover,
                    ),
                  ),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 1, sigmaY: 1),
                    child: Container(
                      color: const Color.fromARGB(
                        255,
                        199,
                        2,
                        146,
                      ).withOpacity(0.6),
                    ),
                  ),
                ),

                // Logo and text
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Row(
                    children: [
                      Image.asset(
                        'images/CBE_Logo1.png',
                        width: 50,
                        height: 50,
                      ),
                      const SizedBox(width: 12),
                      const Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Commercial Bank of Ethiopia',
                            style: TextStyle(
                              color: Color.fromARGB(255, 230, 240, 46),
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'The Bank you can rely on!',
                            style: TextStyle(
                              color: Color.fromARGB(255, 230, 240, 46),
                              fontSize: 8,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Menu items list
          Expanded(
            child: Container(
              color: Colors.white,
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  _buildDrawerItem(
                    icon: Icons.lock,
                    title: 'Change PIN',
                    onTap: () => _navigateTo(context, '/accounts'),
                  ),

                  _buildDrawerItem(
                    icon: Icons.settings,
                    title: 'Settings',
                    onTap: () => _navigateTo(context, '/settings'),
                  ),

                  _buildDrawerItem(
                    icon: Icons.person,
                    title: 'About',
                    onTap: () => _navigateTo(context, '/transfers'),
                  ),
                  _buildDrawerItem(
                    icon: Icons.logout_rounded,
                    title: 'Logout',
                    onTap: () async {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const LoginPage(),
                        ),
                      );
                    },
                  ),
                  _buildDrawerItem(
                    icon: Icons.help_center,
                    title: 'Help & Support',
                    onTap: () => _navigateTo(context, '/help'),
                  ),

                  _buildDrawerItem(
                    icon: Icons.star,
                    title: 'Rate This App',
                    onTap: () => _navigateTo(context, '/payments'),
                  ),
                  _buildDrawerItem(
                    icon: Icons.unsubscribe,
                    title: 'Unsebscribe',
                    onTap: () => _navigateTo(context, '/payments'),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDrawerItem({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: const Color.fromARGB(255, 199, 2, 146)),
      title: Text(
        title,
        style: const TextStyle(
          color: Colors.black,
          fontWeight: FontWeight.w500,
        ),
      ),
      onTap: onTap,
    );
  }

  void _navigateTo(BuildContext context, String route) {
    Navigator.pop(context); // Close drawer
    Navigator.pushNamed(context, route);
  }

  void _handleLogout(BuildContext context) {
    Navigator.pop(context); // Close drawer
    SystemNavigator.pop(); // Exit the app
  }
}
