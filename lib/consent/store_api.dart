import 'dart:convert';

import 'package:http/http.dart' as http;

/// Every store call goes through the youmeya API function, never straight to
/// the store. The function holds the WooCommerce credentials; the app holds
/// none, so nothing secret ships in the APK or the web bundle.
///
/// Point the build at the function:
///   --dart-define=YOUMEYA_API_BASE=https://<region>-youmeya-478a9.cloudfunctions.net
class StoreApiException implements Exception {
  final String message;
  StoreApiException(this.message);

  @override
  String toString() => message;
}

class StoreApi {
  /// Override at build time with --dart-define=YOUMEYA_API_BASE=...
  static const String base = String.fromEnvironment(
    'YOUMEYA_API_BASE',
    defaultValue: 'https://us-central1-youmeya-478a9.cloudfunctions.net',
  );

  static bool get isConfigured => base.isNotEmpty;

  static Uri _uri(String path) => Uri.parse('$base$path');

  static void _requireConfigured() {
    if (!isConfigured) {
      throw StoreApiException(
        'The store service is not configured in this build.',
      );
    }
  }

  static Future<http.Response> listOrders() async {
    _requireConfigured();
    return http.get(_uri('/storeOrders'));
  }

  static Future<http.Response> createOrder(Map<String, dynamic> order) async {
    _requireConfigured();
    return http.post(
      _uri('/storeOrders'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(order),
    );
  }

  static Future<http.Response> createBid(Map<String, dynamic> bid) async {
    _requireConfigured();
    return http.post(
      _uri('/storeBids'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(bid),
    );
  }
}
