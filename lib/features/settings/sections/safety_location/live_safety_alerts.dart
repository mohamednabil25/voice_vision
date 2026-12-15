import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/settings_provider.dart';
import '../../widgets/toggle_row.dart';

class LiveSafetyAlerts extends StatelessWidget {
  const LiveSafetyAlerts({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<SettingsProvider>();
    return ToggleRow(
      icon: Icons.notifications_active_outlined,
      title: provider.tr('Live Safety Alerts', 'تنبيهات السلامة المباشرة'),
      subtitle: provider.tr(
        'While live: share emergency contacts',
        'أثناء التفعيل: مشاركة جهات الطوارئ',
      ),
      value: provider.liveSafetyAlerts,
      onChanged: provider.setLiveSafetyAlerts,
    );
  }
}
