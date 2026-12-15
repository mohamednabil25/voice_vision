import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../widgets/section_title.dart';
import '../../providers/settings_provider.dart';
import 'live_location.dart';
import 'safety_alerts_card.dart';

class SafetyLocationSection extends StatelessWidget {
  const SafetyLocationSection({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<SettingsProvider>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionTitle(
          icon: Icons.location_on_outlined,
          title: provider.tr('Safety & Location', 'السلامة والموقع'),
          trailing: Icons.volume_down_outlined,
        ),
        SizedBox(height: 10),
        LiveLocation(),
        SizedBox(height: 10),
        SafetyAlertsCard(),
        SizedBox(height: 10),
        OpenStreetMapCard(),
      ],
    );
  }
}
