import 'package:flutter/material.dart';
import 'package:voice_vision/core/constants/app_colors.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../providers/settings_provider.dart';

class LogoutButton extends StatelessWidget {
  const LogoutButton({super.key});

  Future<void> _confirmLogout(BuildContext context) async {
    final provider = context.read<SettingsProvider>();
    final shouldLogout = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(provider.tr('Log out?', 'تسجيل الخروج؟')),
        content: Text(
          provider.tr(
            'You will return to the login screen. Are you sure?',
            'ستعود إلى شاشة تسجيل الدخول. هل أنت متأكد؟',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(provider.tr('Cancel', 'إلغاء')),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(provider.tr('Log out', 'تسجيل الخروج')),
          ),
        ],
      ),
    );

    if (shouldLogout == true && context.mounted) context.go('/login');
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<SettingsProvider>();
    return InkWell(
      onTap: () => _confirmLogout(context),
      borderRadius: BorderRadius.circular(8),
      child: Container(
        height: 43,
        padding: const EdgeInsets.symmetric(horizontal: 10),
        decoration: BoxDecoration(
          color: const Color(0xFFFCEBED),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            const Icon(Icons.logout, size: 15, color: AppColors.red),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                provider.tr('Logout', 'تسجيل الخروج'),
                style: const TextStyle(
                  color: AppColors.red,
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
