import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../widgets/section_title.dart';
import '../../providers/settings_provider.dart';
import 'language_selection.dart';
import 'voice_commands.dart';

class VoiceAudioSection extends StatelessWidget {
  const VoiceAudioSection({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<SettingsProvider>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionTitle(
          icon: Icons.record_voice_over_outlined,
          title: provider.tr('Voice & Audio', 'الصوت والمحادثة'),
          trailing: Icons.volume_down_outlined,
        ),
        SizedBox(height: 8),
        LanguageSelection(),
        SizedBox(height: 10),
        VoiceCommands(),
      ],
    );
  }
}
