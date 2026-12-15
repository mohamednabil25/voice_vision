import 'package:flutter/material.dart';

import '../sections/account_caregiver/account_caregiver_section.dart';
import '../sections/accessibility/accessibility_section.dart';
import '../sections/safety_location/safety_location_section.dart';
import '../sections/voice_audio/voice_audio_section.dart';
import '../widgets/profile_header.dart';
import '../widgets/settings_app_bar.dart';
import '../widgets/voice_floating_button.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            const SettingsAppBar(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(14, 12, 14, 84),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: const [
                    ProfileHeader(),
                    SizedBox(height: 12),
                    VoiceAudioSection(),
                    SizedBox(height: 8),
                    AccessibilitySection(),
                    SizedBox(height: 12),
                    SafetyLocationSection(),
                    SizedBox(height: 12),
                    AccountCaregiverSection(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: const VoiceFloatingButton(),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: Container(height: 0, color: Colors.white),
    );
  }
}
