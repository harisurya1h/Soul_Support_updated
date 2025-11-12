import 'dart:async';

/// Very small mock API that simulates network latency and returns canned data.
class MockApi {
  static Future<T> get<T>(String path, {Duration delay = const Duration(milliseconds: 400), T? result}) async {
    await Future.delayed(delay);
    if (result != null) return result;
    throw Exception('No mock result provided for $path');
  }

  static Future<T> post<T>(String path, Map<String, dynamic> body, {Duration delay = const Duration(milliseconds: 400), T? result}) async {
    await Future.delayed(delay);
    if (result != null) return result;
    throw Exception('No mock post result provided for $path');
  }
}
