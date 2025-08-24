import 'package:dio/dio.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'dart:developer';
import '../constants/api_endpoints.dart';
import 'auth_storage_service.dart';

class NetworkService {
  static NetworkService? _instance;
  late Dio _dio;

  NetworkService._internal() {
    log('🌐 [NETWORK_SERVICE] Initializing NetworkService');
    log('📊 [NETWORK_SERVICE] Base URL: ${ApiEndpoints.baseUrl}');
    
    _dio = Dio(BaseOptions(
      baseUrl: ApiEndpoints.baseUrl,
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    ));
    
    log('⚙️ [NETWORK_SERVICE] Dio configured with 30s timeouts');

    _dio.interceptors.add(PrettyDioLogger(
      requestHeader: true,
      requestBody: true,
      responseBody: true,
      responseHeader: false,
      error: true,
      compact: true,
    ));

    // Add auth interceptor
    _dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) async {
        log('📤 [NETWORK_SERVICE] Request interceptor - ${options.method} ${options.path}');
        
        // Skip auth token for authentication routes
        final authRoutes = [
          ApiEndpoints.register,
          ApiEndpoints.login,
          ApiEndpoints.verifyOtp,
        ];
        
        final isAuthRoute = authRoutes.any((route) => options.path.contains(route));
        
        if (!isAuthRoute) {
          // Add authorization token if available for non-auth routes
          final token = await _getStoredToken();
          if (token != null) {
            options.headers['Authorization'] = 'Bearer $token';
            log('🔑 [NETWORK_SERVICE] Added auth token to request');
          } else {
            log('⚠️ [NETWORK_SERVICE] No auth token available for protected route');
          }
        } else {
          // Explicitly remove any authorization token for auth routes
          options.headers.remove('Authorization');
          log('🔓 [NETWORK_SERVICE] Skipping auth token for auth route: ${options.path}');
        }
        
        log('📊 [NETWORK_SERVICE] Request headers: ${options.headers}');
        handler.next(options);
      },
      onError: (error, handler) async {
        log('❌ [NETWORK_SERVICE] Error interceptor triggered');
        log('📊 [NETWORK_SERVICE] Error status: ${error.response?.statusCode}');
        log('📊 [NETWORK_SERVICE] Error data: ${error.response?.data}');
        
        if (error.response?.statusCode == 401) {
          log('🚫 [NETWORK_SERVICE] 401 Unauthorized - handling token expiration');
          await _handleTokenExpiration();
        }
        handler.next(error);
      },
    ));
    
    log('✅ [NETWORK_SERVICE] NetworkService initialization complete');
  }

  static NetworkService get instance {
    _instance ??= NetworkService._internal();
    return _instance!;
  }

  Dio get dio => _dio;

  Future<String?> _getStoredToken() async {
    return await AuthStorageService.instance.getToken();
  }

  Future<void> _handleTokenExpiration() async {
    await AuthStorageService.instance.clearAllData();
  }

  void updateBaseUrl(String baseUrl) {
    _dio.options.baseUrl = baseUrl;
  }

  void updateAuthToken(String? token) {
    log('🔑 [NETWORK_SERVICE] Updating auth token');
    // No longer setting global headers - auth token is handled by interceptor
    // This method is kept for compatibility but doesn't do anything
    log('✅ [NETWORK_SERVICE] Auth token update noted (handled by interceptor)');
  }
}