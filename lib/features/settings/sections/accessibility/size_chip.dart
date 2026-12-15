import 'package:flutter/material.dart';
import 'package:voice_vision/core/constants/app_colors.dart';

class SizeChip extends StatelessWidget {
  const SizeChip({
    super.key,
    required this.text,
    required this.selected,
    required this.onTap,
    this.compact = false,
  });

  final String text;
  final bool selected;
  final VoidCallback onTap;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final chip = Material(
      color: selected ? AppColors.textDark : AppColors.lightBlue,
      borderRadius: BorderRadius.circular(compact ? 6 : 12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(compact ? 6 : 12),
        child: Container(
          height: compact ? 26 : 54,
          alignment: Alignment.center,
          padding: EdgeInsets.symmetric(horizontal: compact ? 6 : 8),
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              text,
              style: TextStyle(
                color: selected ? Colors.white : AppColors.textDark,
                fontSize: compact ? 8 : 14,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),
      ),
    );

    return compact ? chip : Expanded(child: chip);
  }
}
