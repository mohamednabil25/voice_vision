import 'package:flutter/material.dart';
import 'package:voice_vision/main-widgets/localized_text.dart';
import 'package:go_router/go_router.dart';

class AdminSidebar extends StatelessWidget {
  final String selectedItem;

  const AdminSidebar({super.key, required this.selectedItem});

  static const Color navy = Color(0xFF0B2945);
  static const Color activeColor = Color(0xFF304A66);

  final List<Map<String, dynamic>> menuItems = const [
    {
      'title': 'Dashboard',
      'icon': Icons.dashboard_outlined,
      'route': '/admin/admin-dashboard',
    },
    {'title': 'Users', 'icon': Icons.people_outline, 'route': '/admin/users'},
    {
      'title': 'Caregivers',
      'icon': Icons.group_outlined,
      'route': '/admin/caregivers',
    },
    {
      'title': 'Safety Alerts',
      'icon': Icons.shield_outlined,
      'route': '/admin/safety-alerts',
    },
    {
      'title': 'SOS Requests',
      'icon': Icons.warning_amber_outlined,
      'route': '/admin/sos-requests',
    },
    {
      'title': 'Logs',
      'icon': Icons.receipt_long_outlined,
      'route': '/admin/logs',
    },
    {
      'title': 'Profile',
      'icon': Icons.person_outline,
      'route': '/admin/profile',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 210,
      color: navy,
      child: Column(
        children: [
          const SizedBox(height: 25),

          const CircleAvatar(
            radius: 24,
            backgroundColor: Colors.white,
            child: Icon(Icons.shield_outlined, color: navy, size: 28),
          ),

          const SizedBox(height: 12),

          const LocalizedText(
            'CAREGIVER',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              letterSpacing: 1,
            ),
          ),

          const LocalizedText(
            'SAFETY PLATFORM',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 10,
              letterSpacing: 1,
            ),
          ),

          const SizedBox(height: 35),

          Expanded(
            child: ListView.builder(
              itemCount: menuItems.length,
              itemBuilder: (context, index) {
                final item = menuItems[index];

                final isSelected = selectedItem == item['title'];

                return Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 4,
                  ),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(8),
                    onTap: () {
                      context.go(item['route']);
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 13,
                      ),
                      decoration: BoxDecoration(
                        color: isSelected ? activeColor : Colors.transparent,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: [
                          Icon(item['icon'], color: Colors.white70, size: 20),

                          const SizedBox(width: 12),

                          Expanded(
                            child: LocalizedText(
                              item['title'],
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 13,
                                fontWeight: isSelected
                                    ? FontWeight.bold
                                    : FontWeight.normal,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(16),
            child: InkWell(
              onTap: () => context.go('/login'),
              child: const Row(
                children: [
                  Icon(Icons.logout, color: Colors.white70, size: 18),
                  SizedBox(width: 10),
                  LocalizedText(
                    'Logout',
                    style: TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
