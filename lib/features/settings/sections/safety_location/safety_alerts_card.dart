import 'package:flutter/material.dart';
import 'package:voice_vision/core/constants/app_colors.dart';
import 'package:provider/provider.dart';

import '../../providers/settings_provider.dart';

class SafetyAlertsCard extends StatelessWidget {
  const SafetyAlertsCard({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<SettingsProvider>();
    final isArabic = provider.isArabic;
    return Container(
      height: 132,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            children: [
              const Icon(
                Icons.location_searching,
                size: 18,
                color: AppColors.primary,
              ),
              const SizedBox(width: 8),
              Text(
                isArabic ? 'تنبيهات المنطقة الآمنة' : 'Safe Zone Alerts',
                style: const TextStyle(
                  color: AppColors.textDark,
                  fontSize: 13,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const Spacer(),
              Text(
                isArabic ? 'نصف قطر 300 متر' : '300m Radius',
                style: const TextStyle(
                  color: AppColors.textGray,
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            isArabic
                ? 'يبلغ جهات الطوارئ تلقائيًا\nإذا خرجت من النطاق الآمن المحدد.'
                : 'Notifies emergency contacts\nautomatically if you venture outside\nyour preset safe perimeter.',
            style: const TextStyle(
              color: AppColors.textGray,
              fontSize: 12,
              height: 1.35,
            ),
          ),
        ],
      ),
    );
  }
}
