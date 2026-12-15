import 'package:flutter/material.dart';
import 'package:voice_vision/core/constants/app_colors.dart';
import 'package:voice_vision/main-widgets/localized_text.dart';
import 'package:voice_vision/l10n/generated/app_localizations.dart';
import 'package:voice_vision/app_language.dart';
import 'package:voice_vision/Homescrren/homescreen.dart';
import 'package:voice_vision/welcomepage/card2.dart';
import 'package:go_router/go_router.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  static const Color _indigo = AppColors.primary;
  static const Color _teal = AppColors.green;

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
                    label: LocalizedText(
                      AppLocalizations.of(context)!.message097,
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),
                ),
                CircleAvatar(
                  radius: 50,

                  backgroundImage: AssetImage('assets/logos/userLogo.png'),
                ),
                const SizedBox(height: 28),
                LocalizedText(
                  AppLocalizations.of(context)!.message098,
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 10),
                LocalizedText(
                  AppLocalizations.of(context)!.message099,
                  style: TextStyle(fontSize: 14, color: AppColors.textGray),
                ),
                const SizedBox(height: 36),
                RoleCard(
                  icon: Icons.accessibility_new,
                  iconColor: _indigo,
                  iconBg: AppColors.lightBlue,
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
                  iconBg: AppColors.lightBlue,
                  title: AppLocalizations.of(context)!.message088,

                  tagColor: _teal,
                  subtitle: AppLocalizations.of(context)!.message102,
                  onTap: () {
                    context.go('/login');
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
