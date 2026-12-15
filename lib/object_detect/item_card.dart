import 'package:flutter/material.dart';
import 'package:voice_vision/core/constants/app_colors.dart';
import 'package:voice_vision/main-widgets/localized_text.dart';

Widget itemCard({
  required IconData icon,
  required String title,
  required String subtitle,
}) {
  return Container(
    padding: const EdgeInsets.all(10),
    decoration: BoxDecoration(
      color: AppColors.background,
      borderRadius: BorderRadius.circular(12),
    ),
    child: Row(
      children: [
        CircleAvatar(
          radius: 19,
          backgroundColor: AppColors.lightBlue,
          child: Icon(icon, color: AppColors.primary),
        ),

        const SizedBox(width: 10),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              LocalizedText(
                title,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
              LocalizedText(
                subtitle,
                style: const TextStyle(fontSize: 12, color: Colors.black54),
              ),
            ],
          ),
        ),

        CircleAvatar(
          radius: 17,
          backgroundColor: AppColors.lightBlue,
          child: IconButton(
            padding: EdgeInsets.zero,
            iconSize: 17,
            icon: const Icon(Icons.play_arrow),
            color: AppColors.primary,
            onPressed: () {},
          ),
        ),
      ],
    ),
  );
}
