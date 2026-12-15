import 'dart:convert';
import 'package:http/http.dart' as http;

import '../../../core/constants/api_constants.dart';
import '../../../features/caregiver/services/storage_service.dart';

class AuthService {
  // REGISTER
  Future<Map<String, dynamic>> register({
    required String role,
    required String name,
    required String email,
    required String password,
    String? language,
    String? phoneNumber,
  }) async {
    final Map<String, dynamic> requestBody = {
      'role': role,
      'name': name,
      'email': email,
      'password': password,
    };

    // User: send language only.
    if (role == 'User') {
      if (language == null || language.isEmpty) {
        throw ArgumentError('Language is required for user registration.');
      }

      requestBody['language'] = language;
    }
    // Caregiver: send phone number only.
    else if (role == 'Caregiver') {
      if (phoneNumber == null || phoneNumber.trim().isEmpty) {
        throw ArgumentError(
          'Phone number is required for caregiver registration.',
        );
      }

      requestBody['phoneNumber'] = phoneNumber.trim();
    } else {
      throw ArgumentError('Invalid account role.');
    }

    print('REGISTER URL: ${ApiConstants.register}');
    print(
      'REGISTER REQUEST: ${jsonEncode({...requestBody, 'password': '********'})}',
    );

    final response = await http.post(
      Uri.parse(ApiConstants.register),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
      body: jsonEncode(requestBody),
    );

    print('Register Status Code: ${response.statusCode}');
    print('Register Response: ${response.body}');

    final decoded = response.body.isNotEmpty
        ? jsonDecode(response.body)
        : <String, dynamic>{};

    final data = decoded is Map<String, dynamic>
        ? decoded
        : <String, dynamic>{};

    if (response.statusCode == 201) {
      return {'success': true, 'data': data};
    }

    throw Exception(
      data['detail'] ??
          data['title'] ??
          'Registration failed (${response.statusCode})',
    );
  }

  // LOGIN
  Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    final response = await http.post(
      Uri.parse(ApiConstants.login),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
      body: jsonEncode({'email': email, 'password': password}),
    );

    final decoded = response.body.isNotEmpty
        ? jsonDecode(response.body)
        : <String, dynamic>{};

    final data = decoded is Map<String, dynamic>
        ? decoded
        : <String, dynamic>{};

    if (response.statusCode == 200) {
      await StorageService.saveUserData(
        token: data['accessToken'],
        userId: data['userId'],
        name: data['name'],
        role: data['role'],
      );

      return {'success': true, 'data': data};
    }

    throw Exception(
      data['detail'] ??
          data['title'] ??
          'Login failed (${response.statusCode})',
    );
  }
}
