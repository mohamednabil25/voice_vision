class ApiConstants {
  static const String baseUrl = 'https://voicevision.runasp.net/api';

  static const String register = '$baseUrl/UserAuth/register';
  static const String login = '$baseUrl/UserAuth/login';

  static String safeZonesByUser(String userId) =>
      '$baseUrl/SafeZones/user/$userId';

  static const String safeZones = '$baseUrl/SafeZones';
}
