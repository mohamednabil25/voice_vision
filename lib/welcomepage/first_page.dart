import 'package:flutter/material.dart';
import 'package:voice_vision/Homescrren/homescreen.dart';
import 'package:voice_vision/welcomepage/card2.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  static const Color _indigo = Color(0xFF4F5BD5);
  static const Color _teal = Color(0xFF1B8A74);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 10, 53, 84),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircleAvatar(
                  radius: 50,

                  backgroundImage: AssetImage('assets/logo.png.jpeg'),
                ),
                const SizedBox(height: 28),
                const Text(
                  'Welcome to Voice Vision',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Choose how you want to use the app',
                  style: TextStyle(fontSize: 14, color: Color(0xFF8A8FA8)),
                ),
                const SizedBox(height: 36),
                RoleCard(
                  icon: Icons.accessibility_new,
                  iconColor: _indigo,
                  iconBg: const Color(0xFFE6E8F7),
                  title: " Blind",

                  tagColor: _indigo,
                  subtitle: 'Tools to help you navigate and request assistance',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const HomeScreen(),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 16),
                RoleCard(
                  icon: Icons.volunteer_activism,
                  iconColor: _teal,
                  iconBg: const Color(0xFFD7EAE5),
                  title: 'Caregiver',

                  tagColor: _teal,
                  subtitle:
                      'Follow the condition of someone you care about and stay in touch',
                  onTap: () {},
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
