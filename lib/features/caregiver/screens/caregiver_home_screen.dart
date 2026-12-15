import 'package:flutter/material.dart';
import 'package:voice_vision/main-widgets/localized_text.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import '../../../main-widgets/app_logo.dart';
import '../../../core/constants/app_colors.dart';

class CaregiverHomeScreen extends StatefulWidget {
  const CaregiverHomeScreen({super.key});

  @override
  State<CaregiverHomeScreen> createState() => _CaregiverHomeScreenState();
}

class _CaregiverHomeScreenState extends State<CaregiverHomeScreen> {
  int _selectedIndex = 0;
  // Demo location for Sarah (Cairo)
  final LatLng _sarahLocation = LatLng(30.0444, 31.2357);
  void _navigate(int index) {
    setState(() {
      _selectedIndex = index;
    });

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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Row(
          children: [
            SizedBox(
              width: 46,
              height: 46,
              child: ClipOval(
                child: Container(
                  color: const Color(0xFFE2E8EF),
                  alignment: Alignment.center,
                  child: Image.asset(
                    'assets/logos/caregiverLogo.png',
                    width: 46,
                    height: 46,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 10),
            const LocalizedText(
              'HOME',
              style: TextStyle(
                color: AppColors.primary,
                fontWeight: FontWeight.bold,
                fontSize: 16,
                letterSpacing: 1,
              ),
            ),
          ],
        ),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildWelcome(),

              const SizedBox(height: 22),

              _buildLinkedMember(),

              const SizedBox(height: 20),

              _buildSectionTitle(
                'Current Location',
                Icons.location_on_outlined,
              ),

              const SizedBox(height: 12),

              _buildLocationCard(),

              const SizedBox(height: 22),

              _buildSectionTitle(
                'Safety Alerts',
                Icons.warning_amber_rounded,
                isAlert: true,
              ),

              const SizedBox(height: 12),

              _buildAlertCard(),

              const SizedBox(height: 22),

              _buildSectionTitle(
                'Safe Zones',
                Icons.shield_outlined,
                trailing: '2 Active',
              ),

              const SizedBox(height: 12),

              _buildSafeZoneCard(
                'Home Zone',
                'Radius 300 meters • 24/7 Monitor',
                Icons.home_outlined,
              ),

              const SizedBox(height: 10),

              _buildSafeZoneCard(
                'Workplace',
                'Radius 150 meters • Weekdays only',
                Icons.work_outline,
              ),

              const SizedBox(height: 10),

              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () => context.go('/caregiver/safe-zones'),
                  icon: const Icon(Icons.shield_outlined),
                  label: const LocalizedText('Manage Safe Zones'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.primary,
                    side: const BorderSide(color: AppColors.lightBlue),
                    padding: const EdgeInsets.symmetric(vertical: 13),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              Row(
                children: [
                  Expanded(
                    child: _buildActionButton(
                      'Ring Device',
                      Icons.notifications_active_outlined,
                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: _buildActionButton(
                      'Call Sarah',
                      Icons.call_outlined,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),

      bottomNavigationBar: _buildBottomNavigation(),
    );
  }

  // Welcome Section
  Widget _buildWelcome() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              LocalizedText(
                'Welcome Back!',
                style: TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textDark,
                ),
              ),

              SizedBox(height: 5),

              LocalizedText(
                'Here is the latest status of your linked member.',
                style: TextStyle(fontSize: 11, color: AppColors.textGray),
              ),
            ],
          ),
        ),

        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: AppColors.lightBlue,
            shape: BoxShape.circle,
          ),
          child: const Icon(Icons.favorite_outline, color: AppColors.primary),
        ),
      ],
    );
  }

  // Linked Member
  Widget _buildLinkedMember() {
    return _buildCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const LocalizedText(
            'LINKED MEMBER',
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.bold,
              color: AppColors.textGray,
              letterSpacing: 1,
            ),
          ),

          const SizedBox(height: 14),

          Row(
            children: [
              const CircleAvatar(
                radius: 25,
                backgroundColor: AppColors.lightBlue,
                child: Icon(Icons.person, color: AppColors.primary, size: 28),
              ),

              const SizedBox(width: 12),

              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    LocalizedText(
                      'Sarah Hesham',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                        color: AppColors.textDark,
                      ),
                    ),

                    SizedBox(height: 5),

                    LocalizedText(
                      'Primary Ward • ID: 10482',
                      style: TextStyle(fontSize: 10, color: AppColors.textGray),
                    ),
                  ],
                ),
              ),

              _buildStatusBadge('Connected'),
            ],
          ),

          const SizedBox(height: 14),

          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () => context.go('/caregiver/linked-user-profile'),
              icon: const Icon(Icons.person_outline, size: 17),
              label: const LocalizedText('View User Profile'),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.primary,
                backgroundColor: const Color(0xFFF5F7FA),
                side: BorderSide.none,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Location Card
  // Location Card
  Widget _buildLocationCard() {
    return _buildCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.location_on, color: AppColors.primary, size: 18),

              SizedBox(width: 6),

              LocalizedText(
                'Sarah Hesham',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
              ),

              Spacer(),

              LocalizedText(
                'Location Status',
                style: TextStyle(fontSize: 9, color: AppColors.textGray),
              ),
            ],
          ),

          const SizedBox(height: 12),

          // OpenStreetMap Preview
          ClipRRect(
            borderRadius: BorderRadius.circular(9),
            child: SizedBox(
              height: 200,
              width: double.infinity,
              child: FlutterMap(
                options: MapOptions(
                  initialCenter: _sarahLocation,
                  initialZoom: 15,
                  minZoom: 3,
                  maxZoom: 19,
                ),

                children: [
                  // Map Tiles
                  TileLayer(
                    urlTemplate:
                        'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                    userAgentPackageName: 'com.example.caregiver_app',
                  ),

                  // Sarah Location Marker
                  MarkerLayer(
                    markers: [
                      Marker(
                        point: _sarahLocation,
                        width: 120,
                        height: 80,
                        child: Column(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 9,
                                vertical: 5,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(6),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.15),
                                    blurRadius: 5,
                                  ),
                                ],
                              ),
                              child: const LocalizedText(
                                'Sarah Hesham',
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.primary,
                                ),
                              ),
                            ),

                            const Icon(
                              Icons.location_on,
                              color: Colors.red,
                              size: 35,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  // OpenStreetMap Attribution
                  RichAttributionWidget(
                    attributions: [
                      TextSourceAttribution('© OpenStreetMap contributors'),
                    ],
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 12),

          const LocalizedText(
            'Open the map to view the linked member location.',
            style: TextStyle(fontSize: 11, color: AppColors.textGray),
          ),

          const SizedBox(height: 12),

          SizedBox(
            width: double.infinity,
            height: 43,
            child: ElevatedButton.icon(
              onPressed: () => context.go('/caregiver/location'),
              icon: const Icon(Icons.map_outlined, size: 17),
              label: const LocalizedText('View Live Location'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(7),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Safety Alert
  Widget _buildAlertCard() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF0F0),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFFFFD2D2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.warning_amber_rounded, color: Colors.red, size: 19),

              SizedBox(width: 7),

              LocalizedText(
                'Safe Zone Exit',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Color(0xFFB42318),
                  fontSize: 13,
                ),
              ),

              Spacer(),

              LocalizedText(
                'HIGH SEVERITY',
                style: TextStyle(
                  color: Colors.white,
                  backgroundColor: Colors.red,
                  fontSize: 8,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),

          const SizedBox(height: 9),

          const LocalizedText(
            'Sarah stepped outside the designated perimeter '
            'for Workplace Safe Zone.',
            style: TextStyle(fontSize: 11, color: Color(0xFF7A2929)),
          ),

          const SizedBox(height: 9),

          const LocalizedText(
            'Created 14 min ago',
            style: TextStyle(fontSize: 9, color: AppColors.textGray),
          ),

          const SizedBox(height: 10),

          SizedBox(
            width: double.infinity,
            child: TextButton(
              onPressed: () => context.go('/caregiver/alerts'),
              child: const LocalizedText(
                'View All Alerts (3) →',
                style: TextStyle(
                  color: AppColors.primary,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Safe Zone Card
  Widget _buildSafeZoneCard(String title, String subtitle, IconData icon) {
    return _buildCard(
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.lightBlue,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: AppColors.primary, size: 20),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                LocalizedText(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                    color: AppColors.textDark,
                  ),
                ),

                const SizedBox(height: 5),

                LocalizedText(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 9,
                    color: AppColors.textGray,
                  ),
                ),
              ],
            ),
          ),

          const Icon(Icons.check_circle, color: Colors.green, size: 17),
        ],
      ),
    );
  }

  // Quick Action Button
  Widget _buildActionButton(String title, IconData icon) {
    return OutlinedButton.icon(
      onPressed: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: LocalizedText(
              '$title functionality is not connected yet.',
            ),
          ),
        );
      },
      icon: Icon(icon, size: 17),
      label: LocalizedText(title, style: const TextStyle(fontSize: 11)),
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.primary,
        backgroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(vertical: 13),
        side: const BorderSide(color: AppColors.lightBlue),
      ),
    );
  }

  // Section Title
  Widget _buildSectionTitle(
    String title,
    IconData icon, {
    bool isAlert = false,
    String? trailing,
  }) {
    return Row(
      children: [
        Icon(icon, size: 17, color: isAlert ? Colors.red : AppColors.primary),

        const SizedBox(width: 7),

        LocalizedText(
          title,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: AppColors.textDark,
          ),
        ),

        const Spacer(),

        if (trailing != null)
          LocalizedText(
            trailing,
            style: const TextStyle(fontSize: 10, color: AppColors.textGray),
          ),
      ],
    );
  }

  // Status Badge
  Widget _buildStatusBadge(String title) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
      decoration: BoxDecoration(
        color: const Color(0xFFE1F6E8),
        borderRadius: BorderRadius.circular(20),
      ),
      child: LocalizedText(
        title,
        style: const TextStyle(
          fontSize: 9,
          fontWeight: FontWeight.bold,
          color: Color(0xFF16803D),
        ),
      ),
    );
  }

  // Reusable White Card
  Widget _buildCard({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(11),
        border: Border.all(color: const Color(0xFFEDF0F4)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.025),
            blurRadius: 7,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: child,
    );
  }

  // Bottom Navigation
  Widget _buildBottomNavigation() {
    final items = [
      Icons.home_outlined,
      Icons.location_on_outlined,
      Icons.notifications_none,
      Icons.person_outline,
    ];

    final labels = [
      'Home',
      'Location',
      'Alerts',
      'Profile',
    ].map(translateUiText).toList();

    return BottomNavigationBar(
      currentIndex: _selectedIndex,
      type: BottomNavigationBarType.fixed,
      backgroundColor: Colors.white,
      selectedItemColor: AppColors.primary,
      unselectedItemColor: AppColors.textGray,
      selectedFontSize: 11,
      unselectedFontSize: 10,
      elevation: 8,

      onTap: _navigate,

      items: List.generate(
        items.length,
        (index) => BottomNavigationBarItem(
          icon: Icon(items[index]),
          label: labels[index],
        ),
      ),
    );
  }
}
