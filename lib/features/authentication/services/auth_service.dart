import 'dart:convert';
import 'package:http/http.dart' as http;

import '../../../core/constants/api_constants.dart';
import '../../../features/caregiver/services/storage_service.dart';

class AuthService {
  
  // REGISTER
  Future<Map<String, dynamic>> register({
    required String name,
    required String email,
    required String password,
    required String language,
  }) async {
    final response = await http.post(
      Uri.parse(ApiConstants.register),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
      body: jsonEncode({
        'name': name,
        'email': email,
        'password': password,
        'language': language,
      }),
    );
    print('Register Status Code: ${response.statusCode}');
    print('Register Response: ${response.body}');
    final data = jsonDecode(response.body);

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

    final data = jsonDecode(response.body);
print('Login Response: ${response.body}');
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
