import 'package:flutter/material.dart';
import 'package:voice_vision/core/constants/app_colors.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';
import 'package:provider/provider.dart';

import '../../providers/settings_provider.dart';

class LiveLocation extends StatelessWidget {
  const LiveLocation({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<SettingsProvider>();
    final isArabic = provider.isArabic;
    return InkWell(
      onTap: () => provider.setLiveLocation(!provider.liveLocation),
      borderRadius: BorderRadius.circular(12),
      child: Container(
        height: 116,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        decoration: BoxDecoration(
          color: AppColors.background,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Container(
              width: 58,
              height: 58,
              decoration: const BoxDecoration(
                color: Color(0xFFDDE9F8),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.my_location,
                color: AppColors.primary,
                size: 26,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    isArabic ? 'الموقع المباشر' : 'Live Location',
                    style: const TextStyle(
                      color: AppColors.textDark,
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  Text(
                    isArabic ? 'المشاركة' : 'Sharing',
                    style: const TextStyle(
                      color: AppColors.textDark,
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    provider.liveLocation
                        ? (isArabic
                              ? 'نشط • الموقع متاح على\nالجهاز'
                              : 'Active • Device location\navailable')
                        : (isArabic ? 'غير نشط' : 'Inactive'),
                    style: const TextStyle(
                      color: AppColors.textGray,
                      fontSize: 12,
                      height: 1.25,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              height: 32,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: const Color(0xFFE2E6EB),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                provider.liveLocation
                    ? (isArabic ? 'مفعل' : 'Enabled')
                    : (isArabic ? 'غير مفعل' : 'Disabled'),
                style: const TextStyle(
                  color: AppColors.textDark,
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class OpenStreetMapCard extends StatefulWidget {
  const OpenStreetMapCard({super.key});

  @override
  State<OpenStreetMapCard> createState() => _OpenStreetMapCardState();
}

class _OpenStreetMapCardState extends State<OpenStreetMapCard> {
  final MapController _mapController = MapController();
  LatLng _position = const LatLng(30.0444, 31.2357);
  bool _wasLiveLocationEnabled = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final enabled = context.watch<SettingsProvider>().liveLocation;
    if (enabled && !_wasLiveLocationEnabled) {
      _loadPosition();
    }
    _wasLiveLocationEnabled = enabled;
  }

  Future<void> _loadPosition() async {
    if (!context.read<SettingsProvider>().liveLocation) return;
    final enabled = await Geolocator.isLocationServiceEnabled();
    if (!enabled) return;

    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      return;
    }

    try {
      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
        ),
      );
      if (!mounted) return;
      setState(() {
        _position = LatLng(position.latitude, position.longitude);
      });
      _mapController.move(_position, 14);
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<SettingsProvider>();
    final isArabic = provider.isArabic;
    return Container(
      height: 210,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE4EAF1)),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        fit: StackFit.expand,
        children: [
          FlutterMap(
            mapController: _mapController,
            options: MapOptions(initialCenter: _position, initialZoom: 13),
            children: [
              TileLayer(
                urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                userAgentPackageName: 'com.example.flutter_application_1',
              ),
              CircleLayer(
                circles: [
                  CircleMarker(
                    point: _position,
                    radius: 300,
                    useRadiusInMeter: true,
                    color: const Color(0x552F609B),
                    borderColor: AppColors.primary,
                    borderStrokeWidth: 2,
                  ),
                ],
              ),
              MarkerLayer(
                markers: [
                  Marker(
                    point: _position,
                    width: 34,
                    height: 34,
                    child: Container(
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 3),
                      ),
                      child: const Icon(
                        Icons.home,
                        color: Colors.white,
                        size: 18,
                      ),
                    ),
                  ),
                ],
              ),
              RichAttributionWidget(
                attributions: [
                  TextSourceAttribution('OpenStreetMap', onTap: () {}),
                ],
              ),
            ],
          ),
          Positioned(
            left: 10,
            right: 10,
            bottom: 10,
            child: Container(
              height: 38,
              padding: const EdgeInsets.symmetric(horizontal: 10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x220F172A),
                    blurRadius: 5,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                children: [
                  const Icon(Icons.location_on, size: 17, color: AppColors.red),
                  const SizedBox(width: 5),
                  Expanded(
                    child: Text(
                      isArabic
                          ? 'المنزل: نطاق آمن 300 متر'
                          : 'Home Base: 300m Zone',
                      style: const TextStyle(
                        color: AppColors.textDark,
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  Text(
                    isArabic ? 'تم المعايرة' : 'Calibrated',
                    style: const TextStyle(
                      color: AppColors.textDark,
                      fontSize: 10,
                      fontWeight: FontWeight.w800,
                    ),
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
