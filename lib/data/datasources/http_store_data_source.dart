import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../domain/repositories/store_repository.dart';
import 'store_data_source.dart';

/// Adaptează cele două răspunsuri REST v1 la structura internă a magazinului.
/// JSON-ul local nu este folosit ca fallback la o eroare de rețea.
class HttpStoreDataSource implements StoreDataSource {
  HttpStoreDataSource({
    this.client,
    this.timeout = const Duration(seconds: 60),
  });

  static const baseUrl = 'https://test-api-jlbn.onrender.com/lab2026/v1';
  final http.Client? client;
  final Duration timeout;

  @override
  Future<Map<String, dynamic>> load() async {
    final requestClient = client ?? http.Client();
    try {
      final responses = await Future.wait([
        _get(requestClient, '$baseUrl/feed'),
        _get(requestClient, '$baseUrl/feed/details'),
      ]);
      if (!responses[0].containsKey('storeName') ||
          responses[1]['product'] is! Map<String, dynamic>) {
        throw const FormatException('Unexpected v1 response structure');
      }
      return {'homePage': responses[0], 'productPage': responses[1]};
    } on TimeoutException {
      throw const StoreException(
        'The server took too long to respond. Please try again.',
      );
    } on http.ClientException {
      throw const StoreException(
        'Could not connect to the server. Check your connection and try again.',
      );
    } on FormatException {
      throw const StoreException(
        'The server returned invalid JSON data. Please try again.',
      );
    } finally {
      if (client == null) requestClient.close();
    }
  }

  Future<Map<String, dynamic>> _get(http.Client client, String url) async {
    final response = await client
        .get(Uri.parse(url), headers: const {'Accept': 'application/json'})
        .timeout(timeout);
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw StoreException(
        'Could not load store data (HTTP ${response.statusCode}). Please try again.',
      );
    }
    final json = jsonDecode(utf8.decode(response.bodyBytes));
    if (json is! Map<String, dynamic>) {
      throw const FormatException('Expected a JSON object');
    }
    return json;
  }
}
