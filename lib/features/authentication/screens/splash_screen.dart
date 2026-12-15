import 'dart:async';
import 'package:flutter/material.dart';
import 'package:voice_vision/main-widgets/localized_text.dart';
import 'package:go_router/go_router.dart';
import 'package:voice_vision/l10n/generated/app_localizations.dart';
import '../../../main-widgets/app_logo.dart';
import '../../../main-widgets/language_switcher.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    Timer(const Duration(seconds: 3), () {
      if (mounted) {
        context.go('/login');
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: const Color(0xFF071A30),

      body: Stack(
        children: [
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // App Logo
                // App Logo
                Container(
                  width: 115,
                  height: 115,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.white.withOpacity(0.15),
                        blurRadius: 25,
                        spreadRadius: 5,
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(115),
                    child: SizedBox(
                      width: 115,
                      height: 115,
                      child: AppLogo(size: 115),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // App Name
                LocalizedText(
                  l10n.authAppName,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.5,
                  ),
                ),

                const SizedBox(height: 8),

                // Tagline
                LocalizedText(
                  l10n.authTagline,
                  style: TextStyle(color: Colors.white70, fontSize: 12),
                ),
              ],
            ),
          ),
          const PositionedDirectional(
            top: 4,
            end: 12,
            child: SafeArea(
              child: LanguageSwitcher(foregroundColor: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}
