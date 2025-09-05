import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import 'api_config.dart';

class ApiClient {
  final _storage = const FlutterSecureStorage();

  // Récupère le token JWT depuis le stockage sécurisé
  Future<String?> _getAccessToken() async => await _storage.read(key: 'accessToken');

  // Requête GET avec authentification
  Future<http.Response> get(String path) async {
    final token = await _getAccessToken();
    return http.get(
      Uri.parse('${ApiConfig.baseUrl}$path'),
      headers: _headers(token),
    );
  }

  // Requête POST avec authentification et body JSON
  Future<http.Response> post(String path, Map<String, dynamic> body) async {
    final token = await _getAccessToken();
    return http.post(
      Uri.parse('${ApiConfig.baseUrl}$path'),
      headers: _headers(token),
      body: jsonEncode(body),
    );
  }

  // Requête PUT avec authentification et body JSON
  Future<http.Response> put(String path, Map<String, dynamic> body) async {
    final token = await _getAccessToken();
    return http.put(
      Uri.parse('${ApiConfig.baseUrl}$path'),
      headers: _headers(token),
      body: jsonEncode(body),
    );
  }

  // Requête DELETE avec authentification
  Future<http.Response> delete(String path) async {
    final token = await _getAccessToken();
    return http.delete(
      Uri.parse('${ApiConfig.baseUrl}$path'),
      headers: _headers(token),
    );
  }

  // Construction des headers
  Map<String, String> _headers(String? token) {
    final headers = <String, String>{
      'Content-Type': 'application/json',
    };
    if (token != null && token.isNotEmpty) {
      headers['Authorization'] = 'Bearer $token';
    }
    return headers;
  }
}
