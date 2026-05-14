// lib/core/network/api_client.dart
import 'package:dio/dio.dart';
import 'interceptors.dart';

class ApiClient {
  static const String _baseUrl = 'https://your-api.com/api/v1';

  static Dio createDio({String? token}) {
    final dio = Dio(
      BaseOptions(
        baseUrl: _baseUrl,
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 15),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    dio.interceptors.addAll([
      AuthInterceptor(token: token),
      LoggingInterceptor(),
    ]);

    return dio;
  }
}