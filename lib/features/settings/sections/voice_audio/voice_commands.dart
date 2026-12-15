import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/settings_provider.dart';
import '../../widgets/toggle_row.dart';

class VoiceCommands extends StatelessWidget {
  const VoiceCommands({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<SettingsProvider>();
    return ToggleRow(
      icon: Icons.mic_none,
      title: provider.tr('Voice Commands', 'الأوامر الصوتية'),
      value: provider.voiceCommands,
      onChanged: provider.setVoiceCommands,
    );
  }
}
