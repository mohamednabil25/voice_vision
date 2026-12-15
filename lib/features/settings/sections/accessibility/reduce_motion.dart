import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/settings_provider.dart';
import '../../widgets/toggle_row.dart';

class ReduceMotion extends StatelessWidget {
  const ReduceMotion({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<SettingsProvider>();
    return ToggleRow(
      icon: Icons.motion_photos_off_outlined,
      title: provider.tr('Large Buttons Preference', 'تفضيل الأزرار الكبيرة'),
      subtitle: provider.tr(
        'Expands hit target zones to at\nleast 56px',
        'توسيع مساحة ضغط الأزرار\nإلى 56 بكسل',
      ),
      value: provider.largeButtons,
      onChanged: provider.setLargeButtons,
      showIcon: false,
      transparent: true,
      large: true,
    );
  }
}
