import 'package:dio/dio.dart';
import 'dart:developer';
import '../../../../commons/services/network_service.dart';
import '../../../../commons/constants/api_endpoints.dart';
import '../../../../commons/data/models/user_model.dart';

class AuthDatasource {
  final NetworkService _networkService;

  AuthDatasource({NetworkService? networkService})
      : _networkService = networkService ?? NetworkService.instance;

  Future<AuthResponse> register(RegisterRequest request) async {
    try {
      log('🚀 [AUTH_DATASOURCE] Starting registration request');
      log('📊 [AUTH_DATASOURCE] Request data: ${request.toJson()}');
      log('🌐 [AUTH_DATASOURCE] Endpoint: ${ApiEndpoints.baseUrl}${ApiEndpoints.register}');
      
      final response = await _networkService.dio.post(
        ApiEndpoints.register,
        data: request.toJson(),
      );
      
      log('✅ [AUTH_DATASOURCE] Registration response received');
      log('📊 [AUTH_DATASOURCE] Response status: ${response.statusCode}');
      log('📊 [AUTH_DATASOURCE] Response data: ${response.data}');
      
      return AuthResponse.fromJson(response.data);
    } on DioException catch (e) {
      log('❌ [AUTH_DATASOURCE] Registration DioException caught');
      log('📊 [AUTH_DATASOURCE] Error type: ${e.type}');
      log('📊 [AUTH_DATASOURCE] Error message: ${e.message}');
      log('📊 [AUTH_DATASOURCE] Response status: ${e.response?.statusCode}');
      log('📊 [AUTH_DATASOURCE] Response data: ${e.response?.data}');
      log('📊 [AUTH_DATASOURCE] Request options: ${e.requestOptions}');
      throw _handleError(e);
    } catch (e, stackTrace) {
      log('💥 [AUTH_DATASOURCE] Unexpected registration error: $e');
      log('📊 [AUTH_DATASOURCE] Stack trace: $stackTrace');
      throw Exception('Unexpected error during registration: $e');
    }
  }

  Future<AuthResponse> login(LoginRequest request) async {
    try {
      log('🚀 [AUTH_DATASOURCE] Starting login request');
      log('📊 [AUTH_DATASOURCE] Request data: ${request.toJson()}');
      log('🌐 [AUTH_DATASOURCE] Endpoint: ${ApiEndpoints.baseUrl}${ApiEndpoints.login}');
      
      final response = await _networkService.dio.post(
        ApiEndpoints.login,
        data: request.toJson(),
      );
      
      log('✅ [AUTH_DATASOURCE] Login response received');
      log('📊 [AUTH_DATASOURCE] Response status: ${response.statusCode}');
      log('📊 [AUTH_DATASOURCE] Response data: ${response.data}');
      
      return AuthResponse.fromJson(response.data);
    } on DioException catch (e) {
      log('❌ [AUTH_DATASOURCE] Login DioException caught');
      log('📊 [AUTH_DATASOURCE] Error type: ${e.type}');
      log('📊 [AUTH_DATASOURCE] Error message: ${e.message}');
      log('📊 [AUTH_DATASOURCE] Response status: ${e.response?.statusCode}');
      log('📊 [AUTH_DATASOURCE] Response data: ${e.response?.data}');
      log('📊 [AUTH_DATASOURCE] Request options: ${e.requestOptions}');
      throw _handleError(e);
    } catch (e, stackTrace) {
      log('💥 [AUTH_DATASOURCE] Unexpected login error: $e');
      log('📊 [AUTH_DATASOURCE] Stack trace: $stackTrace');
      throw Exception('Unexpected error during login: $e');
    }
  }

  Future<AuthResponse> verifyOtp(OtpVerificationRequest request) async {
    try {
      final response = await _networkService.dio.post(
        ApiEndpoints.verifyOtp,
        data: request.toJson(),
      );
      return AuthResponse.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<UserModel> getUserProfile() async {
    try {
      final response = await _networkService.dio.get(
        ApiEndpoints.userProfile,
      );
      return UserModel.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Exception _handleError(DioException error) {
    log('🔍 [AUTH_DATASOURCE] Processing DioException in _handleError');
    log('📊 [AUTH_DATASOURCE] Error details:');
    log('   - Type: ${error.type}');
    log('   - Message: ${error.message}');
    log('   - Status Code: ${error.response?.statusCode}');
    log('   - Response Headers: ${error.response?.headers}');
    log('   - Response Data: ${error.response?.data}');
    log('   - Request Path: ${error.requestOptions.path}');
    log('   - Request Method: ${error.requestOptions.method}');
    log('   - Request Headers: ${error.requestOptions.headers}');
    log('   - Request Data: ${error.requestOptions.data}');
    
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
        log('⏰ [AUTH_DATASOURCE] Connection timeout error');
        return Exception('Connection timeout. Please check your internet connection.');
      case DioExceptionType.sendTimeout:
        log('📤 [AUTH_DATASOURCE] Send timeout error');
        return Exception('Send timeout. Please check your internet connection.');
      case DioExceptionType.receiveTimeout:
        log('📥 [AUTH_DATASOURCE] Receive timeout error');
        return Exception('Receive timeout. Please check your internet connection.');
      case DioExceptionType.badResponse:
        final statusCode = error.response?.statusCode;
        final responseData = error.response?.data;
        log('❌ [AUTH_DATASOURCE] Bad response error - Status: $statusCode');
        log('📊 [AUTH_DATASOURCE] Full response data: $responseData');
        
        String message = 'An error occurred';
        if (responseData is Map<String, dynamic>) {
          message = responseData['message'] ?? responseData['error'] ?? message;
        } else if (responseData is String) {
          message = responseData;
        }
        
        return Exception('Server error ($statusCode): $message');
      case DioExceptionType.cancel:
        log('🚫 [AUTH_DATASOURCE] Request cancelled error');
        return Exception('Request was cancelled');
      case DioExceptionType.connectionError:
        log('🌐 [AUTH_DATASOURCE] Connection error');
        log('📊 [AUTH_DATASOURCE] Underlying error: ${error.error}');
        return Exception('Cannot connect to server. Please check if the server is running and your internet connection is working.');
      case DioExceptionType.unknown:
        log('❓ [AUTH_DATASOURCE] Unknown error');
        log('📊 [AUTH_DATASOURCE] Underlying error: ${error.error}');
        return Exception('Network error. Please check your internet connection. Details: ${error.error}');
      default:
        log('🔄 [AUTH_DATASOURCE] Default case - unexpected error type');
        return Exception('An unexpected error occurred: ${error.message}');
    }
  }
}