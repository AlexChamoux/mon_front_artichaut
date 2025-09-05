import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import 'api_config.dart';

class ApiClient {
  final _storage = const FlutterSecureStorage();

  Future<String?> _getAccessToken() => _storage.read(key: 'accessToken');

  Future<http.Response> get(String path) async {
    final token = await _getAccessToken();
    return http.get(
      Uri.parse('${ApiConfig.baseUrl}$path'),
      headers: _headers(token),
    );
  }

  Future<http.Response> post(String path, Map<String, dynamic> body) async {
    final token = await _getAccessToken();
    return http.post(
      Uri.parse('${ApiConfig.baseUrl}$path'),
      headers: _headers(token),
      body: jsonEncode(body),
    );
  }

  Map<String, String> _headers(String? token) {
    return {
      'Authorization': token != null ? 'Bearer $token' : '',
      'Content-Type': 'application/json',
    };
  }
}
