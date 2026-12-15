import 'package:flutter/material.dart';
import 'package:voice_vision/core/constants/app_colors.dart';
import 'package:provider/provider.dart';

import '../providers/settings_provider.dart';

class SettingsAppBar extends StatelessWidget {
  const SettingsAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    const navy = AppColors.primary;
    final provider = context.watch<SettingsProvider>();
    final isArabic = provider.isArabic;
    return Container(
      height: 58,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.border)),
      ),
      child: Row(
        children: [
          IconButton(
            tooltip: isArabic ? 'رجوع' : 'Back',
            onPressed: () => Navigator.of(context).maybePop(),
            icon: Icon(
              isArabic ? Icons.arrow_forward : Icons.arrow_back,
              size: 20,
              color: navy,
            ),
          ),
          const SizedBox(width: 2),
          Text(
            isArabic ? 'الإعدادات' : 'Settings',
            style: const TextStyle(
              color: navy,
              fontSize: 16,
              fontWeight: FontWeight.w700,
            ),
          ),
          Spacer(),
          Icon(Icons.settings_outlined, size: 19, color: navy),
          SizedBox(width: 10),
          CircleAvatar(
            radius: 10,
            backgroundColor: navy,
            child: Icon(Icons.person, size: 13, color: Colors.white),
          ),
        ],
      ),
    );
  }
}
