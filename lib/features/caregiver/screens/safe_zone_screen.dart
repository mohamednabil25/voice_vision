import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:voice_vision/main-widgets/localized_text.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:http/http.dart' as http;
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/api_constants.dart';
import '../../../features/caregiver/services/storage_service.dart';

class SafeZoneScreen extends StatefulWidget {
  const SafeZoneScreen({super.key});

  @override
  State<SafeZoneScreen> createState() => _SafeZoneScreenState();
}

class _SafeZoneScreenState extends State<SafeZoneScreen> {
  // Keep backend operations disabled until the replacement API endpoints are provided.
  static const bool _useLegacyBackend = false;
  static const LatLng initialLocation = LatLng(30.0444, 31.2357);

  final List<Map<String, dynamic>> _zones = [];

  LatLng _selectedLocation = initialLocation;

  int _selectedIndex = 0;

  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadZones();
  }

  // ================= API HELPERS =================

  Future<Map<String, String>> _headers() async {
    final token = await StorageService.getToken();

    if (token == null || token.isEmpty) {
      throw Exception('Please login again. Authentication token is missing.');
    }

    return {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer $token',
    };
  }

  dynamic _decodeResponse(http.Response response) {
    if (response.body.isEmpty) return null;

    try {
      return jsonDecode(response.body);
    } catch (_) {
      return response.body;
    }
  }

  Future<String> _getLocationName(double lat, double lng) async {
    try {
      final url = Uri.parse(
        'https://nominatim.openstreetmap.org/reverse'
        '?lat=$lat&lon=$lng&format=json',
      );

      final response = await http.get(
        url,
        headers: {
          'Accept-Language': 'en',
          'User-Agent': 'VoiceVisionCaregiverApp/1.0',
        },
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final address = data['address'];

        if (address != null) {
          final road =
              address['road'] ??
              address['pedestrian'] ??
              address['residential'];

          final area =
              address['suburb'] ??
              address['neighbourhood'] ??
              address['city_district'];

          final city = address['city'] ?? address['town'] ?? address['village'];

          final parts = <String>[];

          if (road != null) parts.add(road);
          if (area != null && area != road) parts.add(area);
          if (city != null && !parts.contains(city)) parts.add(city);

          if (parts.isNotEmpty) {
            return parts.join(', ');
          }
        }

        return data['display_name'] ?? 'Unknown Location';
      }
    } catch (e) {
      debugPrint('Reverse Geocoding Error: $e');
    }

    return translateUiText('Location unavailable');
  }

  String _errorMessage(dynamic data, int statusCode) {
    if (data is Map) {
      if (data['errors'] is Map) {
        final errors = data['errors'] as Map;

        return errors.values
            .expand((value) => value is List ? value : [value])
            .join('\n');
      }

      return data['detail']?.toString() ??
          data['message']?.toString() ??
          data['title']?.toString() ??
          'Request failed: $statusCode';
    }

    return translateUiText('Request failed: $statusCode');
  }

  // ================= GET SAFE ZONES =================

  Future<void> _loadZones() async {
    if (!_useLegacyBackend) {
      if (mounted) setState(() => _isLoading = false);
      return;
    }

    if (mounted) {
      setState(() {
        _isLoading = true;
      });
    }

    try {
      final response = await http.get(
        Uri.parse('${ApiConstants.baseUrl}/SafeZones/me'),
        headers: await _headers(),
      );

      final data = _decodeResponse(response);

      if (response.statusCode == 200) {
        dynamic items = data;

        // Supports both direct arrays and wrapped responses.
        if (items is Map && items['data'] != null) {
          items = items['data'];
        }

        if (items is Map && items['items'] != null) {
          items = items['items'];
        }

        if (items is Map) {
          items = [items];
        }

        if (items is! List) {
          throw Exception('Unexpected SafeZones response format.');
        }

        final loadedZones = await Future.wait(
          items.map<Future<Map<String, dynamic>>>((item) async {
            final lat = (item['centerLat'] as num).toDouble();
            final lng = (item['centerLng'] as num).toDouble();

            final locationName = await _getLocationName(lat, lng);

            return {
              'id': item['id'].toString(),
              'name': item['zoneName'] ?? '',
              'radius': (item['radius'] as num).toDouble(),
              'latitude': lat,
              'longitude': lng,
              'address': locationName,
            };
          }),
        );

        if (!mounted) return;

        setState(() {
          _zones
            ..clear()
            ..addAll(loadedZones);
        });
      } else {
        throw Exception(_errorMessage(data, response.statusCode));
      }
    } catch (e) {
      if (mounted) {
        _message(e.toString().replaceFirst('Exception: ', ''));
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  // ================= POST SAFE ZONE =================

  Future<void> _addZone({
    required String name,
    required double radius,
    required double latitude,
    required double longitude,
  }) async {
    if (!_useLegacyBackend) {
      final address = await _getLocationName(latitude, longitude);
      if (!mounted) return;
      setState(() {
        _zones.add({
          'id': DateTime.now().microsecondsSinceEpoch.toString(),
          'name': name,
          'radius': radius,
          'latitude': latitude,
          'longitude': longitude,
          'address': address,
        });
      });
      return;
    }

    final userId = await StorageService.getUserId();

    if (userId == null || userId.isEmpty) {
      throw Exception('User ID not found. Please login again.');
    }

    final response = await http.post(
      Uri.parse('${ApiConstants.baseUrl}/SafeZones'),
      headers: await _headers(),
      body: jsonEncode({
        'userId': userId,
        'zoneName': name,
        'centerLat': latitude,
        'centerLng': longitude,
        'radius': radius.round(),
      }),
    );

    final data = _decodeResponse(response);

    if (response.statusCode != 200 && response.statusCode != 201) {
      throw Exception(_errorMessage(data, response.statusCode));
    }
  }

  // ================= PUT SAFE ZONE =================

  Future<void> _updateZone({
    required String id,
    required String name,
    required double radius,
    required double latitude,
    required double longitude,
  }) async {
    if (!_useLegacyBackend) {
      final address = await _getLocationName(latitude, longitude);
      if (!mounted) return;
      final index = _zones.indexWhere((zone) => zone['id'] == id);
      if (index < 0) return;
      setState(() {
        _zones[index] = {
          ..._zones[index],
          'name': name,
          'radius': radius,
          'latitude': latitude,
          'longitude': longitude,
          'address': address,
        };
      });
      return;
    }

    final userId = await StorageService.getUserId();

    final response = await http.put(
      Uri.parse('${ApiConstants.baseUrl}/SafeZones/$id'),
      headers: await _headers(),
      body: jsonEncode({
        'userId': userId,
        'zoneName': name,
        'centerLat': latitude,
        'centerLng': longitude,
        'radius': radius.round(),
      }),
    );

    final data = _decodeResponse(response);

    if (response.statusCode != 200 && response.statusCode != 204) {
      throw Exception(_errorMessage(data, response.statusCode));
    }
  }

  // ================= DELETE SAFE ZONE =================

  Future<void> _deleteZoneFromApi(String id) async {
    if (!_useLegacyBackend) return;

    final response = await http.delete(
      Uri.parse('${ApiConstants.baseUrl}/SafeZones/$id'),
      headers: await _headers(),
    );

    final data = _decodeResponse(response);

    if (response.statusCode != 200 && response.statusCode != 204) {
      throw Exception(_errorMessage(data, response.statusCode));
    }
  }

  // ================= NAVIGATION =================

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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          onPressed: () => context.go('/caregiver/home'),
          icon: const Icon(Icons.arrow_back, color: AppColors.primary),
        ),
        title: const LocalizedText(
          'Safe Zone Settings',
          style: TextStyle(
            color: AppColors.textDark,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: _loadZones,
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _header(),

                const SizedBox(height: 18),

                _memberCard(),

                const SizedBox(height: 20),

                _sectionTitle('Active Geofences', Icons.shield_outlined),

                const SizedBox(height: 12),

                if (_isLoading)
                  const Center(
                    child: Padding(
                      padding: EdgeInsets.all(30),
                      child: CircularProgressIndicator(),
                    ),
                  )
                else if (_zones.isEmpty)
                  _emptyState()
                else
                  ..._zones.map((zone) => _zoneCard(zone)),

                const SizedBox(height: 18),

                _addZoneButton(),

                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),

      bottomNavigationBar: _bottomNavigation(),
    );
  }

  // Header

  Widget _header() {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        LocalizedText(
          'Safe Zone Settings',
          style: TextStyle(
            color: AppColors.textDark,
            fontSize: 21,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 6),
        LocalizedText(
          'Manage geographical boundaries and '
          'monitor your linked member.',
          style: TextStyle(color: AppColors.textGray, fontSize: 12),
        ),
      ],
    );
  }

  // Member card

  Widget _memberCard() {
    return _card(
      child: Row(
        children: [
          const Icon(Icons.shield_outlined, color: AppColors.primary, size: 22),
          const SizedBox(width: 10),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                LocalizedText(
                  '${_zones.length} Monitored Perimeters',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 5),
                const LocalizedText(
                  'Caregiver Safety Alert System',
                  style: TextStyle(fontSize: 10, color: AppColors.textGray),
                ),
              ],
            ),
          ),

          _badge('Active'),
        ],
      ),
    );
  }

  // Empty state

  Widget _emptyState() {
    return _card(
      child: const Center(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            children: [
              Icon(
                Icons.location_off_outlined,
                size: 40,
                color: AppColors.textGray,
              ),
              SizedBox(height: 10),
              LocalizedText(
                'No Safe Zones Found',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
              ),
              SizedBox(height: 5),
              LocalizedText(
                'Add your first safe zone to get started.',
                style: TextStyle(color: AppColors.textGray, fontSize: 12),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Safe Zone card

  Widget _zoneCard(Map<String, dynamic> zone) {
    final lat = (zone['latitude'] as num).toDouble();
    final lng = (zone['longitude'] as num).toDouble();
    final radius = (zone['radius'] as num).toDouble();

    return Container(
      margin: const EdgeInsets.only(bottom: 13),
      child: _card(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 20,
                  backgroundColor: AppColors.lightBlue,
                  child: Icon(
                    zone['name'] == 'Home'
                        ? Icons.home_outlined
                        : Icons.business_outlined,
                    color: AppColors.primary,
                  ),
                ),

                const SizedBox(width: 10),

                Expanded(
                  child: LocalizedText(
                    zone['name'],
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                _badge('Active'),
              ],
            ),

            const SizedBox(height: 12),

            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFF2F4F7),
                borderRadius: BorderRadius.circular(9),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _infoRow('Radius', '${radius.round()} meters'),

                  const SizedBox(height: 10),

                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(
                        Icons.location_on_outlined,
                        color: AppColors.primary,
                        size: 17,
                      ),
                      const SizedBox(width: 6),

                      Expanded(
                        child: LocalizedText(
                          zone['address'] ?? 'Location unavailable',
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppColors.textDark,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 12),

            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => _showZoneForm(zone: zone),
                    icon: const Icon(Icons.edit_outlined, size: 17),
                    label: const LocalizedText('Edit'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.primary,
                    ),
                  ),
                ),

                const SizedBox(width: 10),

                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => _deleteZone(zone),
                    icon: const Icon(Icons.delete_outline, size: 17),
                    label: const LocalizedText('Delete'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.red,
                      side: const BorderSide(color: Colors.red),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Add button

  Widget _addZoneButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: () => _showZoneForm(),
        icon: const Icon(Icons.add),
        label: const LocalizedText('Add Safe Zone'),
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 15),
        ),
      ),
    );
  }

  // Add / Edit form

  Future<void> _showZoneForm({Map<String, dynamic>? zone}) async {
    final isEditing = zone != null;

    final nameController = TextEditingController(
      text: isEditing ? zone['name'] : '',
    );

    final radiusController = TextEditingController(
      text: isEditing ? zone['radius'].toString() : '300',
    );

    final addressController = TextEditingController();

    final formKey = GlobalKey<FormState>();
    final mapController = MapController();

    bool isSaving = false;

    LatLng dialogLocation = isEditing
        ? LatLng(
            (zone['latitude'] as num).toDouble(),
            (zone['longitude'] as num).toDouble(),
          )
        : _selectedLocation;
    bool mapReady = false;
    final saved = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            Future<void> searchPlace() async {
              final query = addressController.text.trim();

              if (query.isEmpty) {
                _message('Please enter a place or address.');
                return;
              }

              try {
                final url = Uri.parse(
                  'https://nominatim.openstreetmap.org/search'
                  '?q=${Uri.encodeComponent(query)}&format=json&limit=1',
                );

                final response = await http.get(
                  url,
                  headers: {
                    'Accept-Language': 'en',
                    'User-Agent': 'VoiceVisionCaregiverApp/1.0',
                  },
                );

                debugPrint('Search Status: ${response.statusCode}');
                debugPrint('Search Response: ${response.body}');

                if (response.statusCode != 200) {
                  _message('Location search failed. Please try again.');
                  return;
                }

                final results = jsonDecode(response.body);

                if (results.isEmpty) {
                  _message('Location not found.');
                  return;
                }

                final place = results[0];

                final newLocation = LatLng(
                  double.parse(place['lat']),
                  double.parse(place['lon']),
                );

                setDialogState(() {
                  dialogLocation = newLocation;
                  addressController.text = place['display_name'];
                });

                if (mapReady) {
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    mapController.move(newLocation, 16);
                  });
                }
              } catch (e) {
                debugPrint('Search Error: $e');
                _message('Something went wrong while searching.');
              }
            }

            final radius = double.tryParse(radiusController.text) ?? 300;

            return AlertDialog(
              title: LocalizedText(
                isEditing ? 'Edit Safe Zone' : 'Add Safe Zone',
              ),

              content: SizedBox(
                width: 450,
                child: SingleChildScrollView(
                  child: Form(
                    key: formKey,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _formField(
                          nameController,
                          'Zone Name',
                          'Enter zone name',
                        ),

                        const SizedBox(height: 12),

                        _formField(
                          radiusController,
                          'Radius (meters)',
                          'Enter radius',
                          numeric: true,
                          onChanged: (_) {
                            setDialogState(() {});
                          },
                        ),

                        const SizedBox(height: 15),

                        TextField(
                          controller: addressController,
                          decoration: InputDecoration(
                            labelText: translateUiText('Search Location'),
                            hintText: translateUiText('Enter place or address'),
                            prefixIcon: const Icon(Icons.search),
                            suffixIcon: IconButton(
                              onPressed: searchPlace,
                              icon: const Icon(
                                Icons.search,
                                color: AppColors.primary,
                              ),
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(9),
                            ),
                          ),
                          onSubmitted: (_) => searchPlace(),
                        ),

                        const SizedBox(height: 15),

                        SizedBox(
                          height: 230,
                          child: FlutterMap(
                            mapController: mapController,
                            options: MapOptions(
                              initialCenter: dialogLocation,
                              initialZoom: 14,

                              onMapReady: () {
                                mapReady = true;
                              },

                              onTap: (tapPosition, point) {
                                setDialogState(() {
                                  dialogLocation = point;
                                });
                              },
                            ),
                            children: [
                              TileLayer(
                                urlTemplate:
                                    'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                                userAgentPackageName:
                                    'com.example.caregiver_app',
                              ),

                              CircleLayer(
                                circles: [
                                  CircleMarker(
                                    point: dialogLocation,
                                    radius: radius > 0 ? radius : 300,
                                    useRadiusInMeter: true,
                                    color: AppColors.primary.withOpacity(0.15),
                                    borderColor: AppColors.primary,
                                    borderStrokeWidth: 2,
                                  ),
                                ],
                              ),

                              MarkerLayer(
                                markers: [
                                  Marker(
                                    point: dialogLocation,
                                    width: 40,
                                    height: 40,
                                    child: const Icon(
                                      Icons.location_pin,
                                      color: Colors.red,
                                      size: 40,
                                    ),
                                  ),
                                ],
                              ),

                              RichAttributionWidget(
                                attributions: [
                                  TextSourceAttribution(
                                    '© OpenStreetMap contributors',
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 12),

                        const LocalizedText(
                          'Search for an address or tap the map '
                          'to select the location.',
                          style: TextStyle(fontSize: 11, color: Colors.grey),
                          textAlign: TextAlign.center,
                        ),

                        const SizedBox(height: 10),

                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF2F4F7),
                            borderRadius: BorderRadius.circular(9),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              LocalizedText(
                                'Latitude: ${dialogLocation.latitude.toStringAsFixed(6)}',
                                style: const TextStyle(fontSize: 11),
                              ),
                              const SizedBox(height: 5),
                              LocalizedText(
                                'Longitude: ${dialogLocation.longitude.toStringAsFixed(6)}',
                                style: const TextStyle(fontSize: 11),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              actions: [
                TextButton(
                  onPressed: isSaving
                      ? null
                      : () => Navigator.pop(dialogContext),
                  child: const LocalizedText('Cancel'),
                ),

                ElevatedButton(
                  onPressed: isSaving
                      ? null
                      : () async {
                          if (!formKey.currentState!.validate()) {
                            return;
                          }

                          final parsedRadius = double.tryParse(
                            radiusController.text,
                          );

                          if (parsedRadius == null || parsedRadius <= 0) {
                            _message('Enter a valid radius.');
                            return;
                          }

                          setDialogState(() {
                            isSaving = true;
                          });

                          try {
                            final name = nameController.text.trim();
                            final lat = dialogLocation.latitude;
                            final lng = dialogLocation.longitude;

                            if (isEditing) {
                              await _updateZone(
                                id: zone['id'].toString(),
                                name: name,
                                radius: parsedRadius,
                                latitude: lat,
                                longitude: lng,
                              );
                            } else {
                              await _addZone(
                                name: name,
                                radius: parsedRadius,
                                latitude: lat,
                                longitude: lng,
                              );
                            }

                            if (!mounted || !dialogContext.mounted) {
                              return;
                            }

                            setState(() {
                              _selectedLocation = dialogLocation;
                            });

                            Navigator.pop(dialogContext, true);
                          } catch (e) {
                            if (dialogContext.mounted) {
                              setDialogState(() {
                                isSaving = false;
                              });

                              _message(
                                e.toString().replaceFirst('Exception: ', ''),
                              );
                            }
                          }
                        },
                  child: isSaving
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : LocalizedText(isEditing ? 'Save Changes' : 'Save'),
                ),
              ],
            );
          },
        );
      },
    );
    if (saved == true && mounted) {
      _message(
        'Safe-zone changes are temporary until the new backend is connected.',
      );

      await _loadZones();
    }
    nameController.dispose();
    radiusController.dispose();
    addressController.dispose();
  }

  // Form field

  Widget _formField(
    TextEditingController controller,
    String label,
    String hint, {
    bool numeric = false,
    void Function(String)? onChanged,
  }) {
    return TextFormField(
      controller: controller,
      onChanged: onChanged,
      keyboardType: numeric
          ? const TextInputType.numberWithOptions(decimal: true, signed: false)
          : TextInputType.text,
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return translateUiText('Required field');
        }

        if (numeric) {
          final number = double.tryParse(value);

          if (number == null || number <= 0) {
            return translateUiText('Enter a valid positive number');
          }
        }

        return null;
      },
      decoration: InputDecoration(
        labelText: translateUiText(label),
        hintText: translateUiText(hint),
        filled: true,
        fillColor: const Color(0xFFF5F7FA),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(9)),
      ),
    );
  }

  // Delete Safe Zone

  Future<void> _deleteZone(Map<String, dynamic> zone) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const LocalizedText('Delete Safe Zone?'),
        content: LocalizedText(
          'Are you sure you want to delete ${zone['name']}?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const LocalizedText('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const LocalizedText(
              'Delete',
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );

    if (confirmed != true) return;

    try {
      await _deleteZoneFromApi(zone['id'].toString());

      if (!mounted) return;

      setState(() {
        _zones.remove(zone);
      });

      _message(
        'Safe-zone changes are temporary until the new backend is connected.',
      );
    } catch (e) {
      if (!mounted) return;

      _message(e.toString().replaceFirst('Exception: ', ''));
    }
  }

  // Section title

  Widget _sectionTitle(String title, IconData icon) {
    return Row(
      children: [
        Icon(icon, color: AppColors.primary, size: 19),
        const SizedBox(width: 8),
        LocalizedText(
          title,
          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
        ),
      ],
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
        LocalizedText(
          value,
          style: const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.bold,
            color: AppColors.textDark,
          ),
        ),
      ],
    );
  }

  // Badge

  Widget _badge(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFFE1F6E8),
        borderRadius: BorderRadius.circular(20),
      ),
      child: LocalizedText(
        text,
        style: const TextStyle(
          color: Color(0xFF16803D),
          fontSize: 10,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  // Reusable card

  Widget _card({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFEDF0F4)),
      ),
      child: child,
    );
  }

  // Message

  void _message(String text) {
    if (!mounted) return;

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: LocalizedText(text)));
  }

  // Bottom navigation

  Widget _bottomNavigation() {
    return BottomNavigationBar(
      currentIndex: _selectedIndex,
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
