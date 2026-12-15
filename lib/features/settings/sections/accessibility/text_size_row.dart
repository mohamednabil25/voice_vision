import 'package:flutter/material.dart';
import 'package:voice_vision/core/constants/app_colors.dart';
import 'package:provider/provider.dart';

import '../../providers/settings_provider.dart';

class TextSizeRow extends StatelessWidget {
  const TextSizeRow({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<SettingsProvider>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          provider.tr('Text Size Scaling', 'تغيير حجم الخط'),
          style: const TextStyle(
            color: AppColors.textDark,
            fontSize: 16,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'A',
              style: TextStyle(
                color: AppColors.textDark,
                fontSize: 14,
                fontWeight: FontWeight.w700,
              ),
            ),
            Text(
              '${(provider.textScaleValue * 100).round()}%',
              style: const TextStyle(
                color: AppColors.textDark,
                fontSize: 16,
                fontWeight: FontWeight.w800,
              ),
            ),
            const Text(
              'A',
              style: TextStyle(
                color: AppColors.textDark,
                fontSize: 22,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        Slider(
          value: provider.textScaleValue,
          min: SettingsProvider.minTextScale,
          max: SettingsProvider.maxTextScale,
          divisions: 14,
          label: '${(provider.textScaleValue * 100).round()}%',
          activeColor: AppColors.textDark,
          onChanged: provider.setTextScale,
        ),
        Text(
          '${provider.tr('Font Preview', 'معاينة الخط')}: ${(16 * provider.textScaleValue).round()}px',
          style: const TextStyle(
            color: AppColors.textGray,
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
