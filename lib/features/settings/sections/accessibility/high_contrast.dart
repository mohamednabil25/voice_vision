import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/settings_provider.dart';
import '../../widgets/toggle_row.dart';

class HighContrast extends StatelessWidget {
  const HighContrast({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<SettingsProvider>();
    return ToggleRow(
      icon: Icons.format_paint_outlined,
      title: provider.tr('High Contrast Mode', 'الوضع عالي التباين'),
      subtitle: provider.tr(
        'Pure 7:1+ luminance ratios on\nall surfaces',
        'تباين واضح أعلى من 7:1\nعلى كل الأسطح',
      ),
      value: provider.highContrast,
      onChanged: provider.setHighContrast,
      showIcon: false,
      transparent: true,
      large: true,
    );
  }
}
