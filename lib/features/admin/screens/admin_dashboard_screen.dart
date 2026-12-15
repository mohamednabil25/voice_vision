import 'package:flutter/material.dart';
import 'package:voice_vision/main-widgets/localized_text.dart';
import 'package:go_router/go_router.dart';

import '../widgets/admin_sidebar.dart';
import '../../../main-widgets/app_logo.dart';

const Color navy = Color(0xFF0B2948);
const Color background = Color(0xFFF5F7FA);
const Color primaryText = Color(0xFF20252B);
const Color secondaryText = Color(0xFF536A8C);

class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isDesktop = constraints.maxWidth > 750;

        return Scaffold(
          backgroundColor: background,

          // Sidebar on small screens
          drawer: isDesktop
              ? null
              : Drawer(child: AdminSidebar(selectedItem: 'Dashboard')),

          body: SafeArea(
            child: Row(
              children: [
                // Desktop sidebar
                if (isDesktop) const AdminSidebar(selectedItem: 'Dashboard'),

                Expanded(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.all(isDesktop ? 24 : 14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _header(context, isDesktop),

                        const SizedBox(height: 20),

                        _statistics(),

                        const SizedBox(height: 25),

                        _section(
                          'Recent Safety Alerts',
                          'Real-time Stream',
                          _alertsTable(),
                        ),

                        const SizedBox(height: 20),

                        _section(
                          'Recent SOS Requests',
                          'Priority Queue',
                          _sosTable(),
                        ),

                        const SizedBox(height: 20),

                        _section(
                          'Recent System Logs',
                          'Audit Trail',
                          _logsTable(),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // Dashboard header
  Widget _header(BuildContext context, bool isDesktop) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          if (!isDesktop)
            Builder(
              builder: (context) {
                return IconButton(
                  icon: const Icon(Icons.menu, color: navy),
                  onPressed: () {
                    Scaffold.of(context).openDrawer();
                  },
                );
              },
            ),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const LocalizedText(
                  'Admin Dashboard',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: primaryText,
                  ),
                ),

                const SizedBox(height: 5),

                const LocalizedText(
                  'Monitor system activity and safety records.',
                  style: TextStyle(fontSize: 12, color: secondaryText),
                ),
              ],
            ),
          ),

          if (isDesktop)
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: background,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Row(
                children: [
                  ClipOval(child: AppLogo(size: 32)),

                  SizedBox(width: 10),

                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      LocalizedText(
                        'System Administrator',
                        style: TextStyle(fontSize: 11),
                      ),

                      LocalizedText(
                        'ADM-9402',
                        style: TextStyle(fontSize: 9, color: secondaryText),
                      ),
                    ],
                  ),
                ],
              ),
            )
          else
            IconButton(
              onPressed: () {
                context.go('/admin/profile');
              },
              icon: const Icon(Icons.account_circle_outlined, color: navy),
            ),
        ],
      ),
    );
  }

  // Statistics cards
  Widget _statistics() {
    final stats = [
      [
        'TOTAL USERS',
        '1,248',
        'Registered visually impaired users',
        Icons.person_outline,
        '/admin/users',
      ],
      [
        'TOTAL CAREGIVERS',
        '892',
        'Active caregiver accounts',
        Icons.verified_user_outlined,
        '/admin/caregivers',
      ],
      [
        'SAFETY ALERTS',
        '142',
        'Recorded alerts this month',
        Icons.warning_amber_outlined,
        '/admin/safety-alerts',
      ],
      [
        'SOS REQUESTS',
        '18',
        'Logged emergency signals',
        Icons.notifications_active_outlined,
        '/admin/sos-requests',
      ],
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        int count = 4;

        if (constraints.maxWidth < 900) {
          count = 2;
        }

        if (constraints.maxWidth < 450) {
          count = 1;
        }

        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: stats.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: count,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: count == 1 ? 2.2 : 1.35,
          ),
          itemBuilder: (context, index) {
            final item = stats[index];

            return InkWell(
              borderRadius: BorderRadius.circular(10),
              onTap: () => context.go(item[4] as String),
              child: Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: LocalizedText(
                            item[0] as String,
                            style: const TextStyle(
                              fontSize: 10,
                              color: secondaryText,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),

                        Container(
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: background,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Icon(
                            item[3] as IconData,
                            size: 17,
                            color: navy,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 12),

                    LocalizedText(
                      item[1] as String,
                      style: const TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                        color: primaryText,
                      ),
                    ),

                    const SizedBox(height: 5),

                    Expanded(
                      child: LocalizedText(
                        item[2] as String,
                        style: const TextStyle(
                          fontSize: 10,
                          color: secondaryText,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  // Section container
  Widget _section(String title, String badge, Widget child) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                const Icon(Icons.dashboard_outlined, color: navy, size: 17),

                const SizedBox(width: 8),

                Expanded(
                  child: LocalizedText(
                    title,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: primaryText,
                    ),
                  ),
                ),

                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: background,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: LocalizedText(
                    badge,
                    style: const TextStyle(fontSize: 9, color: secondaryText),
                  ),
                ),
              ],
            ),
          ),

          child,
        ],
      ),
    );
  }

  // Table builder
  Widget _table(List<String> headers, List<List<String>> rows) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        headingRowColor: WidgetStateProperty.all(const Color(0xFFF0F2F5)),

        headingRowHeight: 38,
        dataRowMinHeight: 48,
        dataRowMaxHeight: 60,
        columnSpacing: 22,
        horizontalMargin: 14,

        columns: headers.map((header) {
          return DataColumn(
            label: LocalizedText(
              header,
              style: const TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.bold,
                color: secondaryText,
              ),
            ),
          );
        }).toList(),

        rows: rows.map((row) {
          return DataRow(
            cells: row.map((value) {
              return DataCell(
                LocalizedText(
                  value,
                  style: const TextStyle(fontSize: 10, color: primaryText),
                ),
              );
            }).toList(),
          );
        }).toList(),
      ),
    );
  }

  // Safety alerts table
  Widget _alertsTable() {
    return _table(
      ['Alert ID', 'Alert Type', 'Severity', 'Created At', 'Status'],
      [
        ['ALT-1092', 'Safe Zone Exit', 'High', 'Oct 30, 10:18 AM', 'Monitored'],
        ['ALT-1091', 'Fire', 'Medium', 'Oct 30, 08:45 AM', 'Logged'],
        [
          'ALT-1090',
          'Device Reconnected',
          'Low',
          'Oct 29, 14:10 PM',
          'Resolved',
        ],
      ],
    );
  }

  // SOS requests table
  Widget _sosTable() {
    return _table(
      ['SOS ID', 'Message Text', 'Sent At', 'Delivery Status'],
      [
        [
          'SOS-402',
          'Emergency assistance requested near 4th & Market St',
          'Oct 30, 10:19 AM',
          'Delivered to Caregiver',
        ],
        [
          'SOS-401',
          'Voice triggered distress beacon',
          'Oct 28, 16:32 PM',
          'Delivered & Acknowledged',
        ],
      ],
    );
  }

  // System logs table
  Widget _logsTable() {
    return _table(
      ['Log ID', 'Action', 'Details', 'Created At'],
      [
        [
          'LOG-8841',
          'Caregiver Link Confirmed',
          'Caregiver ID 892 approved link with User 1248',
          'Oct 30, 09:30 AM',
        ],
        [
          'LOG-8840',
          'Geofence Boundary Check',
          'SafeZone ZONE-0194 radius evaluation active',
          'Oct 30, 09:15 AM',
        ],
        [
          'LOG-8839',
          'User Authentication',
          'Admin ADM-9402 session established via secure portal',
          'Oct 30, 08:00 AM',
        ],
      ],
    );
  }
}
