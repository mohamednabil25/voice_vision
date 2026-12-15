import 'package:flutter/material.dart';
import 'package:voice_vision/core/constants/app_colors.dart';
import 'package:provider/provider.dart';

import '../../providers/settings_provider.dart';

class AccountCard extends StatelessWidget {
  const AccountCard({
    super.key,
    required this.initials,
    required this.title,
    required this.subtitle,
    required this.trailing,
  });

  final String initials;
  final String title;
  final String subtitle;
  final String trailing;

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<SettingsProvider>();
    return InkWell(
      onTap: () => ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            provider.tr('$title account selected', 'تم اختيار حساب $title'),
          ),
        ),
      ),
      borderRadius: BorderRadius.circular(8),
      child: Container(
        constraints: const BoxConstraints(minHeight: 55),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        decoration: BoxDecoration(
          color: AppColors.background,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 11,
              backgroundColor: AppColors.lightBlue,
              child: Text(
                initials,
                style: const TextStyle(
                  color: AppColors.textDark,
                  fontSize: 9,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            const SizedBox(width: 7),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: AppColors.textDark,
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      color: AppColors.textGray,
                      fontSize: 8,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    trailing,
                    style: const TextStyle(
                      color: AppColors.textGray,
                      fontSize: 7,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.chevron_right,
              size: 14,
              color: AppColors.textDark,
            ),
          ],
        ),
      ),
    );
  }
}
