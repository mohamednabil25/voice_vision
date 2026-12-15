import 'package:flutter/material.dart';
import 'package:voice_vision/main-widgets/localized_text.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_colors.dart';

class AlertsScreen extends StatefulWidget {
  const AlertsScreen({super.key});

  @override
  State<AlertsScreen> createState() => _AlertsScreenState();
}

class _AlertsScreenState extends State<AlertsScreen> {
  static const navy = AppColors.primary;

  int _selectedIndex = 2;

  bool _showSOS = false;

  final List<Map<String, dynamic>> _safetyAlerts = [
    {
      'title': 'Safe Zone Exit',
      'description': 'Sarah exited the Downtown Workplace boundary.',
      'time': 'Today, 10:18 AM',
      'severity': 'High Severity',
      'read': false,
      'destination': '/caregiver/location',
      'icon': Icons.location_off_outlined,
    },
    {
      'title': 'Re-entered Safe Zone',
      'description': 'Sarah returned to the Home Residence zone.',
      'time': 'Yesterday, 5:30 PM',
      'severity': 'Low Severity',
      'read': true,
      'destination': '/caregiver/safe-zones',
      'icon': Icons.location_on_outlined,
    },
    {
      'title': 'Safe Zone Exit',
      'description': 'Sarah exited the Home perimeter.',
      'time': 'Yesterday, 2:15 PM',
      'severity': 'Medium Severity',
      'read': true,
      'destination': '/caregiver/location',
      'icon': Icons.location_off_outlined,
    },
  ];

  final List<Map<String, dynamic>> _sosRecords = [
    {
      'title': 'Emergency SOS',
      'description':
          'Sarah requested emergency assistance. '
          'Please check her shared location and contact her.',
      'time': 'Today, 9:45 AM',
      'severity': 'Emergency',
      'read': false,
      'destination': '/caregiver/location',
      'icon': Icons.sos,
    },
    {
      'title': 'Obstacle Warning',
      'description':
          'Voice Vision detected a possible ground-level '
          'obstacle ahead, such as a hole. The user received '
          'an audio warning.',
      'time': 'Today, 9:20 AM',
      'severity': 'Warning',
      'read': true,
      'destination': '/caregiver/location',
      'icon': Icons.warning_amber_rounded,
    },
    {
      'title': 'SOS Record',
      'description':
          'An emergency notification was recorded. '
          'The event details are available for review.',
      'time': 'Yesterday, 6:10 PM',
      'severity': 'Emergency',
      'read': true,
      'destination': '/caregiver/location',
      'icon': Icons.sos,
    },
  ];

  List<Map<String, dynamic>> get _currentAlerts =>
      _showSOS ? _sosRecords : _safetyAlerts;

  int get _unreadCount =>
      _currentAlerts.where((alert) => alert['read'] == false).length;

  void _navigate(int index) {
    setState(() => _selectedIndex = index);

    switch (index) {
      case 0:
        context.go('/caregiver/home');
        break;
      case 1:
        context.go('/caregiver/location');
        break;
      case 2:
        context.go('/caregiver/alerts');
        break;
      case 3:
        context.go('/caregiver/profile');
        break;
    }
  }

  void _markAsRead(Map<String, dynamic> alert) {
    setState(() {
      alert['read'] = true;
    });
  }

  void _markAllAsRead() {
    setState(() {
      for (final alert in _currentAlerts) {
        alert['read'] = true;
      }
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: LocalizedText('All alerts marked as read.')),
    );
  }

  void _viewDetails(Map<String, dynamic> alert) {
    _markAsRead(alert);

    final destination = alert['destination'] as String;

    context.go(destination);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),

      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: navy,
        elevation: 0,

        title: Row(
          children: [
            ClipOval(
              child: Image.asset(
                'assets/logos/caregiverLogo.png',
                width: 36,
                height: 36,
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(width: 10),

            const LocalizedText(
              'Alerts',
              style: TextStyle(
                color: navy,
                fontWeight: FontWeight.bold,
                fontSize: 17,
              ),
            ),
          ],
        ),

        actions: [
          IconButton(
            onPressed: _markAllAsRead,
            tooltip: translateUiText('Mark all as read'),
            icon: const Icon(Icons.done_all),
          ),
        ],
      ),

      body: SafeArea(
        child: Column(
          children: [
            _summaryCard(),

            const SizedBox(height: 15),

            _tabs(),

            const SizedBox(height: 15),

            _sectionHeader(),

            const SizedBox(height: 12),

            Expanded(
              child: _currentAlerts.isEmpty
                  ? _emptyState()
                  : ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemCount: _currentAlerts.length,
                      itemBuilder: (context, index) {
                        final alert = _currentAlerts[index];

                        return _alertCard(alert);
                      },
                    ),
            ),
          ],
        ),
      ),

      bottomNavigationBar: _bottomNavigation(),
    );
  }

  Widget _summaryCard() {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: navy,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.notifications_active_outlined,
            color: Colors.white,
            size: 35,
          ),

          const SizedBox(width: 13),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const LocalizedText(
                  'Alerts Management',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),

                const SizedBox(height: 5),

                LocalizedText(
                  '$_unreadCount unread notifications',
                  style: const TextStyle(color: Colors.white70, fontSize: 11),
                ),
              ],
            ),
          ),

          CircleAvatar(
            backgroundColor: Colors.white,
            child: LocalizedText(
              '$_unreadCount',
              style: const TextStyle(color: navy, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  Widget _tabs() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(11),
          border: Border.all(color: const Color(0xFFE7ECF1)),
        ),
        child: Row(
          children: [
            Expanded(
              child: _tabButton(
                title: 'Safety Alerts',
                count: _safetyAlerts.length,
                selected: !_showSOS,
                onTap: () {
                  setState(() {
                    _showSOS = false;
                  });
                },
              ),
            ),

            const SizedBox(width: 5),

            Expanded(
              child: _tabButton(
                title: 'SOS Records',
                count: _sosRecords.length,
                selected: _showSOS,
                onTap: () {
                  setState(() {
                    _showSOS = true;
                  });
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _tabButton({
    required String title,
    required int count,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(9),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 13, horizontal: 8),
        decoration: BoxDecoration(
          color: selected ? navy : Colors.transparent,
          borderRadius: BorderRadius.circular(9),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Flexible(
              child: LocalizedText(
                title,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: selected ? Colors.white : navy,
                  fontWeight: FontWeight.bold,
                  fontSize: 11,
                ),
              ),
            ),

            const SizedBox(width: 5),

            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
              decoration: BoxDecoration(
                color: selected ? Colors.white : const Color(0xFFE8EDF2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: LocalizedText(
                '$count',
                style: TextStyle(
                  fontSize: 9,
                  fontWeight: FontWeight.bold,
                  color: selected ? navy : Colors.black54,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _sectionHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18),
      child: Row(
        children: [
          Icon(
            _showSOS ? Icons.sos : Icons.notifications_active_outlined,
            color: navy,
            size: 19,
          ),

          const SizedBox(width: 8),

          LocalizedText(
            _showSOS ? 'SOS Records' : 'Recent Safety Events',
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
          ),

          const Spacer(),

          const LocalizedText(
            'Sync Preview',
            style: TextStyle(color: Colors.green, fontSize: 10),
          ),
        ],
      ),
    );
  }

  Widget _alertCard(Map<String, dynamic> alert) {
    final isRead = alert['read'] as bool;

    final isSOS = _showSOS;

    final severity = alert['severity'] as String;

    final isHigh = severity == 'High Severity' || severity == 'Emergency';

    final color = isHigh ? Colors.red : Colors.orange;

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(13),
        border: Border.all(
          color: isRead ? const Color(0xFFE8EDF2) : const Color(0xFFB8D9EA),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(alert['icon'] as IconData, color: color, size: 22),

              const SizedBox(width: 8),

              Expanded(
                child: LocalizedText(
                  alert['title'],
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                    color: navy,
                  ),
                ),
              ),

              if (!isRead)
                Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: navy,
                    shape: BoxShape.circle,
                  ),
                ),
            ],
          ),

          const SizedBox(height: 12),

          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _severityBadge(severity, color),

              _timeBadge(alert['time']),
            ],
          ),

          const SizedBox(height: 12),

          LocalizedText(
            alert['description'],
            style: const TextStyle(
              color: Colors.black87,
              fontSize: 12,
              height: 1.5,
            ),
          ),

          if (isSOS && alert['title'] == 'Obstacle Warning') ...[
            const SizedBox(height: 12),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFFFF5E9),
                borderRadius: BorderRadius.circular(9),
                border: Border.all(color: const Color(0xFFFFE1B9)),
              ),
              child: const Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.warning_amber_rounded, color: Colors.orange),

                  SizedBox(width: 8),

                  Expanded(
                    child: LocalizedText(
                      'Possible ground-level hazard. '
                      'The user received an audio warning. '
                      'Check the shared location if available.',
                      style: TextStyle(fontSize: 11, height: 1.5),
                    ),
                  ),
                ],
              ),
            ),
          ],

          const SizedBox(height: 14),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () => _viewDetails(alert),
              icon: const Icon(Icons.arrow_forward, size: 16),
              label: LocalizedText(
                isSOS
                    ? 'View Location Details'
                    : alert['title'] == 'Re-entered Safe Zone'
                    ? 'View Safe Zone'
                    : 'View Details',
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: navy,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 13),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _severityBadge(String title, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.warning_amber_rounded, color: color, size: 12),

          const SizedBox(width: 4),

          LocalizedText(
            title,
            style: TextStyle(
              color: color,
              fontSize: 10,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _timeBadge(String time) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F3F6),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.access_time, size: 12, color: Colors.grey),

          const SizedBox(width: 4),

          LocalizedText(
            time,
            style: const TextStyle(color: Colors.black54, fontSize: 10),
          ),
        ],
      ),
    );
  }

  Widget _emptyState() {
    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.notifications_off_outlined, size: 55, color: Colors.grey),

          SizedBox(height: 12),

          LocalizedText(
            'No notifications found',
            style: TextStyle(color: Colors.grey, fontSize: 16),
          ),
        ],
      ),
    );
  }

  Widget _bottomNavigation() {
    return BottomNavigationBar(
      currentIndex: _selectedIndex,
      type: BottomNavigationBarType.fixed,
      backgroundColor: Colors.white,
      selectedItemColor: navy,
      unselectedItemColor: Colors.grey,
      selectedFontSize: 10,
      unselectedFontSize: 10,
      onTap: _navigate,

      items: [
        BottomNavigationBarItem(
          icon: Icon(Icons.home_outlined),
          label: translateUiText('Home'),
        ),

        BottomNavigationBarItem(
          icon: Icon(Icons.location_on_outlined),
          label: translateUiText('Location'),
        ),

        BottomNavigationBarItem(
          icon: Icon(Icons.notifications_none),
          label: translateUiText('Alerts'),
        ),

        BottomNavigationBarItem(
          icon: Icon(Icons.person_outline),
          label: translateUiText('Profile'),
        ),
      ],
    );
  }
}
