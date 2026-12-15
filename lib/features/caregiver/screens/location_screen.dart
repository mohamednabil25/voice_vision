import 'package:flutter/material.dart';
import 'package:voice_vision/main-widgets/localized_text.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_colors.dart';

class LocationScreen extends StatefulWidget {
  const LocationScreen({super.key});

  @override
  State<LocationScreen> createState() => _LocationScreenState();
}

class _LocationScreenState extends State<LocationScreen> {
  static const LatLng demoLocation = LatLng(30.0444, 31.2357);

  LatLng _location = demoLocation;

  // OpenStreetMap controller
  final MapController _mapController = MapController();

  bool _isRefreshing = false;

  void _navigate(int index) {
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

  // Refresh location (Demo)
  Future<void> _refreshLocation() async {
    setState(() {
      _isRefreshing = true;
    });

    // Demo refresh. Backend location integration is pending.
    await Future.delayed(const Duration(seconds: 1));

    if (!mounted) return;

    // Move map to current location
    _mapController.move(_location, 16);

    setState(() {
      _isRefreshing = false;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: LocalizedText(
          'Location refreshed. Backend integration is pending.',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,

        title: const Row(
          children: [
            Icon(Icons.location_on_outlined, color: AppColors.primary),
            SizedBox(width: 8),
            LocalizedText(
              'Location',
              style: TextStyle(
                color: AppColors.textDark,
                fontWeight: FontWeight.bold,
                fontSize: 17,
              ),
            ),
          ],
        ),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _memberHeader(),

              const SizedBox(height: 15),

              _map(),

              const SizedBox(height: 15),

              _locationDetails(),

              const SizedBox(height: 15),

              _navigateCard(),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),

      bottomNavigationBar: _bottomNavigation(),
    );
  }

  // Member information
  Widget _memberHeader() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(11),
      ),
      child: Row(
        children: [
          const CircleAvatar(
            radius: 18,
            backgroundColor: AppColors.lightBlue,
            child: Icon(Icons.person, color: AppColors.primary),
          ),

          const SizedBox(width: 10),

          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                LocalizedText(
                  'Sarah Hesham',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                ),
                SizedBox(height: 4),
                LocalizedText(
                  'Connected',
                  style: TextStyle(fontSize: 10, color: Colors.green),
                ),
              ],
            ),
          ),

          Container(
            padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
            decoration: BoxDecoration(
              color: const Color(0xFFE1F6E8),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const LocalizedText(
              'Online',
              style: TextStyle(
                fontSize: 10,
                color: Color(0xFF16803D),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // OpenStreetMap
  Widget _map() {
    return Container(
      height: 310,
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(13)),
      clipBehavior: Clip.antiAlias,

      child: FlutterMap(
        mapController: _mapController,

        options: MapOptions(
          initialCenter: _location,
          initialZoom: 16,
          minZoom: 3,
          maxZoom: 19,
        ),

        children: [
          // Map tiles
          TileLayer(
            urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
            userAgentPackageName: 'com.example.caregiver_app',
          ),

          // Sarah's location marker
          MarkerLayer(
            markers: [
              Marker(
                point: _location,
                width: 120,
                height: 75,

                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(7),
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
                          color: AppColors.textDark,
                        ),
                      ),
                    ),

                    const Icon(Icons.location_pin, color: Colors.red, size: 38),
                  ],
                ),
              ),
            ],
          ),

          // OpenStreetMap attribution
          RichAttributionWidget(
            attributions: [
              TextSourceAttribution('© OpenStreetMap contributors'),
            ],
          ),
        ],
      ),
    );
  }

  // Location information
  Widget _locationDetails() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(13),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const LocalizedText(
            'CURRENT LOCATION',
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.bold,
              color: AppColors.textGray,
              letterSpacing: 1,
            ),
          ),

          const SizedBox(height: 8),

          const LocalizedText(
            'Market St & 4th St',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 4),

          const LocalizedText(
            'Cairo, Nasr city',
            style: TextStyle(fontSize: 11, color: AppColors.textGray),
          ),

          const SizedBox(height: 15),

          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFF1F3F6),
              borderRadius: BorderRadius.circular(9),
            ),
            child: Column(
              children: [
                _infoRow(
                  'Latitude',
                  '${_location.latitude.toStringAsFixed(6)}°',
                ),

                const SizedBox(height: 10),

                _infoRow(
                  'Longitude',
                  '${_location.longitude.toStringAsFixed(6)}°',
                ),

                const SizedBox(height: 10),

                _infoRow('Recorded At', 'Today, 10:24 AM (~7 mins ago)'),
              ],
            ),
          ),

          const SizedBox(height: 15),

          // Refresh location
          SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton.icon(
              onPressed: _isRefreshing ? null : _refreshLocation,

              icon: _isRefreshing
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 2,
                      ),
                    )
                  : const Icon(Icons.refresh),

              label: LocalizedText(
                _isRefreshing ? 'Refreshing...' : 'Refresh Location',
              ),

              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
              ),
            ),
          ),

          const SizedBox(height: 12),

          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFF1F3F6),
              borderRadius: BorderRadius.circular(9),
            ),
            child: const Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.info_outline, color: AppColors.primary, size: 18),

                SizedBox(width: 8),

                Expanded(
                  child: LocalizedText(
                    'Location sharing is designed to update '
                    'periodically or upon request. Live user '
                    'location integration is pending.',
                    style: TextStyle(
                      fontSize: 10,
                      height: 1.5,
                      color: AppColors.textGray,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Navigation card
  Widget _navigateCard() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.navigation_outlined,
            color: AppColors.primary,
            size: 24,
          ),

          const SizedBox(width: 12),

          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                LocalizedText(
                  'Navigate to Sarah',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                ),

                SizedBox(height: 5),

                LocalizedText(
                  'Location navigation preview',
                  style: TextStyle(color: AppColors.textGray, fontSize: 10),
                ),
              ],
            ),
          ),

          OutlinedButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: LocalizedText('Navigation integration is pending.'),
                ),
              );
            },
            child: const LocalizedText(
              'Directions',
              style: TextStyle(fontSize: 11),
            ),
          ),
        ],
      ),
    );
  }

  // Information row
  Widget _infoRow(String title, String value) {
    return Row(
      children: [
        Expanded(
          child: LocalizedText(
            title,
            style: const TextStyle(fontSize: 11, color: AppColors.textGray),
          ),
        ),

        Flexible(
          child: LocalizedText(
            value,
            textAlign: TextAlign.end,
            style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
          ),
        ),
      ],
    );
  }

  // Bottom navigation
  Widget _bottomNavigation() {
    return BottomNavigationBar(
      currentIndex: 1,
      type: BottomNavigationBarType.fixed,
      selectedItemColor: AppColors.primary,
      unselectedItemColor: Colors.grey,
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
