import 'package:flutter/material.dart';
import 'package:voice_vision/l10n/generated/app_localizations.dart';
import 'package:voice_vision/app_language.dart';
import 'package:voice_vision/Homescrren/homescreen.dart';
import 'package:voice_vision/welcomepage/card2.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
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
                Align(
                  alignment: AlignmentDirectional.topEnd,
                  child: TextButton.icon(
                    onPressed: () {
                      AppLanguage.toggle();
                      setState(() {});
                    },
                    icon: const Icon(Icons.language, color: Colors.white),
                    label: Text(
                      AppLocalizations.of(context)!.message097,
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),
                ),
                CircleAvatar(
                  radius: 50,

                  backgroundImage: AssetImage('assets/logos/logo.png'),
                ),
                const SizedBox(height: 28),
                Text(
                  AppLocalizations.of(context)!.message098,
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  AppLocalizations.of(context)!.message099,
                  style: TextStyle(fontSize: 14, color: Color(0xFF8A8FA8)),
                ),
                const SizedBox(height: 36),
                RoleCard(
                  icon: Icons.accessibility_new,
                  iconColor: _indigo,
                  iconBg: const Color(0xFFE6E8F7),
                  title: AppLocalizations.of(context)!.message100,

                  tagColor: _indigo,
                  subtitle: AppLocalizations.of(context)!.message101,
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
                  title: AppLocalizations.of(context)!.message088,

                  tagColor: _teal,
                  subtitle: AppLocalizations.of(context)!.message102,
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
