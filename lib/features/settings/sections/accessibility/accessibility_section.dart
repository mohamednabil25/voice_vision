import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../widgets/section_title.dart';
import '../../providers/settings_provider.dart';
import 'high_contrast.dart';
import 'reduce_motion.dart';
import 'text_size_row.dart';

class AccessibilitySection extends StatelessWidget {
  const AccessibilitySection({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<SettingsProvider>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionTitle(
          icon: Icons.remove_red_eye_outlined,
          title: provider.tr(
            'Accessibility & Display',
            'إمكانية الوصول والعرض',
          ),
          trailing: Icons.volume_down_outlined,
        ),
        const SizedBox(height: 10),
        Container(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: const [
              BoxShadow(
                color: Color(0x100F172A),
                blurRadius: 8,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextSizeRow(),
              SizedBox(height: 10),
              HighContrast(),
              ReduceMotion(),
            ],
          ),
        ),
      ],
    );
  }
}
