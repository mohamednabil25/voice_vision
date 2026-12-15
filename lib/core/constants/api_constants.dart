class ApiConstants {
  static const String baseUrl = 'https://voicevision.runasp.net/api';

  static const String register = '$baseUrl/Auth/register';
  static const String login = '$baseUrl/Auth/login';

  static const String safeZones = '$baseUrl/SafeZones';

  static const String safeZonesMe = '$baseUrl/SafeZones/me';

  static String safeZoneById(String id) => '$baseUrl/SafeZones/$id';

  static String safeZonesByUser(String userId) =>
      '$baseUrl/SafeZones/user/$userId';
}
