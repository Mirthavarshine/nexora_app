// the single HTTP client for the whole app
// lib/core/network/interceptors.dart
import 'package:dio/dio.dart';

class AuthInterceptor extends Interceptor {
  // You'll inject a token storage service here later
  // For now, placeholder
  final String? token;
  AuthInterceptor({this.token});

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (token != null) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    super.onRequest(options, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    // 401 = token expired → trigger logout later
    if (err.response?.statusCode == 401) {
      // Will wire to AuthBloc once built
    }
    super.onError(err, handler);
  }
}

class LoggingInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    print('→ ${options.method} ${options.path}');
    super.onRequest(options, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    print('← ${response.statusCode} ${response.requestOptions.path}');
    super.onResponse(response, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    print('✗ ${err.message}');
    super.onError(err, handler);
  }
}