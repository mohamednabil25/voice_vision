import 'package:flutter/material.dart';
import 'package:voice_vision/core/constants/app_colors.dart';

class ToggleRow extends StatelessWidget {
  const ToggleRow({
    super.key,
    required this.icon,
    required this.title,
    this.subtitle,
    required this.value,
    required this.onChanged,
    this.showIcon = true,
    this.transparent = false,
    this.large = false,
  });

  final IconData icon;
  final String title;
  final String? subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;
  final bool showIcon;
  final bool transparent;
  final bool large;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(minHeight: large ? 76 : 48),
      padding: EdgeInsets.symmetric(horizontal: large ? 0 : 10, vertical: 7),
      decoration: BoxDecoration(
        color: transparent ? Colors.transparent : AppColors.background,
        borderRadius: BorderRadius.circular(large ? 0 : 8),
        border: transparent
            ? const Border(bottom: BorderSide(color: AppColors.border))
            : null,
      ),
      child: Row(
        children: [
          if (showIcon) ...[
            Icon(icon, size: 16, color: AppColors.textDark),
            const SizedBox(width: 8),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: AppColors.textDark,
                    fontSize: large ? 14 : 10,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                if (subtitle != null) ...[
                  const SizedBox(height: 2),
                  Text(
                    subtitle!,
                    style: TextStyle(
                      color: AppColors.textGray,
                      fontSize: large ? 12 : 8,
                      height: large ? 1.35 : 1.15,
                    ),
                  ),
                ],
              ],
            ),
          ),
          Transform.scale(
            scale: large ? 1 : 0.72,
            child: Switch(
              value: value,
              onChanged: onChanged,
              activeThumbColor: Colors.white,
              activeTrackColor: AppColors.textDark,
              inactiveThumbColor: Colors.white,
              inactiveTrackColor: AppColors.border,
            ),
          ),
        ],
      ),
    );
  }
}
