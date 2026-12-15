import 'package:flutter/material.dart';
import 'package:voice_vision/core/constants/app_colors.dart';
import 'package:provider/provider.dart';

import '../../providers/settings_provider.dart';

class ChangePassword extends StatelessWidget {
  const ChangePassword({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<SettingsProvider>();
    return InkWell(
      onTap: () => ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            provider.tr(
              'Change password form opened',
              'تم فتح نموذج تغيير كلمة المرور',
            ),
          ),
        ),
      ),
      borderRadius: BorderRadius.circular(8),
      child: Container(
        height: 43,
        padding: const EdgeInsets.symmetric(horizontal: 10),
        decoration: BoxDecoration(
          color: AppColors.background,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            const Icon(
              Icons.settings_outlined,
              size: 15,
              color: AppColors.textDark,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                provider.tr('Change Password', 'تغيير كلمة المرور'),
                style: const TextStyle(
                  color: AppColors.textDark,
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                ),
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
