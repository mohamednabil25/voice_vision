import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../widgets/section_title.dart';
import '../../providers/settings_provider.dart';
import 'account_card.dart';
import 'change_password.dart';
import 'logout_button.dart';

class AccountCaregiverSection extends StatelessWidget {
  const AccountCaregiverSection({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<SettingsProvider>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionTitle(
          icon: Icons.person_outline,
          title: provider.tr('Account & Caregiver', 'الحساب ومقدم الرعاية'),
          trailing: Icons.volume_down_outlined,
        ),
        SizedBox(height: 8),
        AccountCard(
          initials: 'M',
          title: 'Mohamed (Usar)',
          subtitle: 'melamedo20@example.com',
          trailing: provider.tr(
            'Primary Caregiver • Phone',
            'مقدم الرعاية الأساسي • هاتف',
          ),
        ),
        SizedBox(height: 8),
        AccountCard(
          initials: 'S',
          title: 'Sarah Mohamed',
          subtitle: 'sarahmohamed@gmail.com',
          trailing: provider.tr('Secondary', 'رعاية ثانوية'),
        ),
        SizedBox(height: 8),
        ChangePassword(),
        SizedBox(height: 8),
        LogoutButton(),
      ],
    );
  }
}
