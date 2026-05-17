import 'dart:convert';

import 'package:app_bur/core/constants/api_endpoints.dart';
import 'package:http/http.dart' as http;

class ApiClient {
  ApiClient({http.Client? client}) : _client = client ?? http.Client();

  final http.Client _client;

  /// Optional API Key support (in case you switch to an API that requires it).
  /// Run app with: flutter run --dart-define=API_KEY=YOUR_KEY
  static const String _apiKey = String.fromEnvironment('API_KEY', defaultValue: '');

  Future<Map<String, dynamic>> getJson(
    String path, {
    Map<String, String>? query,
  }) async {
    final uri = Uri.parse('${ApiEndpoints.baseUrl}$path').replace(
      queryParameters: <String, String>{
        ...?query,
        if (_apiKey.isNotEmpty) 'api_key': _apiKey,
      },
    );

    final res = await _client.get(uri, headers: {
      if (_apiKey.isNotEmpty) 'X-API-Key': _apiKey,
    });

    if (res.statusCode < 200 || res.statusCode >= 300) {
      throw Exception('HTTP ${res.statusCode}: ${res.body}');
    }

    final decoded = jsonDecode(res.body);
    if (decoded is Map<String, dynamic>) return decoded;
    throw Exception('Unexpected JSON shape');
  }
}

