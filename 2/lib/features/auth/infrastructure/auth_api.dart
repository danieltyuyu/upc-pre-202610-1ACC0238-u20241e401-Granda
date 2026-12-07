import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

class AuthApi {
  final String baseUrl =
      'https://petapi-591531460223.us-central1.run.app/api/users/login';

  Future<String> login(String email, String password) async {
    final uri = Uri.parse(baseUrl);
    final response = await http.post(
      uri,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'email': email, 'password': password}),
    );

    if (response.statusCode == HttpStatus.ok) {
      final decoded = jsonDecode(response.body) as Map<String, dynamic>;
      final token =
          (decoded['token'] ?? decoded['accessToken'] ?? decoded['jwt'] ?? '')
              .toString();
      if (token.isEmpty) {
        throw Exception('Authentication token missing in response');
      }
      return token;
    } else {
      String message = 'Invalid email or password';
      try {
        final decoded = jsonDecode(response.body);
        if (decoded is Map<String, dynamic>) {
          message =
              (decoded['message'] ?? decoded['error'] ?? message).toString();
        }
      } catch (_) {}
      throw Exception(message);
    }
  }
}
