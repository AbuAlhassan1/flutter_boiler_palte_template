import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import '../constants/app_constants.dart';
import '../storage/secure_storage_service.dart';
import '../dependency_injection/service_locator.dart';

/// Dio client configured with interceptors for the application
class DioClient {
  late final Dio _dio;
  
  DioClient() {
    _dio = Dio(BaseOptions(
      baseUrl: AppConstants.baseUrl,
      connectTimeout: const Duration(milliseconds: AppConstants.connectionTimeout),
      receiveTimeout: const Duration(milliseconds: AppConstants.receiveTimeout),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    ));
    
    _setupInterceptors();
  }
  
  Dio get dio => _dio;
  
  /// Setup interceptors for logging, authentication, and error handling
  void _setupInterceptors() {
    // Request interceptor to add authentication token
    _dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) async {
        // Add authorization token to requests
        final token = await sl<SecureStorageService>().getAccessToken();
        if (token != null) {
          options.headers['Authorization'] = 'Bearer $token';
        }
        handler.next(options);
      },
      onError: (error, handler) async {
        // Handle token refresh on 401 errors
        if (error.response?.statusCode == 401) {
          if (await _refreshToken()) {
            // Retry the request with new token
            final clonedRequest = await _dio.request(
              error.requestOptions.path,
              options: Options(
                method: error.requestOptions.method,
                headers: error.requestOptions.headers,
              ),
              data: error.requestOptions.data,
              queryParameters: error.requestOptions.queryParameters,
            );
            return handler.resolve(clonedRequest);
          }
        }
        handler.next(error);
      },
    ));
    
    // Logging interceptor (for development)
    _dio.interceptors.add(LogInterceptor(
      requestBody: true,
      responseBody: true,
      logPrint: (log) {
        // Only print in debug mode
        if (kDebugMode) {
          print('DIO: $log');
        }
      },
    ));
  }
  
  /// Attempt to refresh the authentication token
  Future<bool> _refreshToken() async {
    try {
      final secureStorage = sl<SecureStorageService>();
      final refreshToken = await secureStorage.getRefreshToken();
      
      if (refreshToken == null) return false;
      
      final response = await _dio.post(
        AppConstants.refreshTokenEndpoint,
        data: {'refresh_token': refreshToken},
        options: Options(
          headers: {'Authorization': null}, // Remove auth header for refresh
        ),
      );
      
      if (response.statusCode == 200) {
        final newAccessToken = response.data['access_token'];
        final newRefreshToken = response.data['refresh_token'];
        
        await secureStorage.saveAccessToken(newAccessToken);
        await secureStorage.saveRefreshToken(newRefreshToken);
        
        return true;
      }
    } catch (e) {
      // Refresh failed, user needs to login again
      await sl<SecureStorageService>().clearAll();
    }
    
    return false;
  }
}
