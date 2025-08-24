import 'dart:developer';
import '../../domain/entities/auth_entity.dart';
import '../datasources/auth_datasource.dart';
import '../../../../commons/data/models/user_model.dart';
import '../../../../commons/services/network_service.dart';
import '../../../../commons/services/auth_storage_service.dart';

class AuthRepository {
  final AuthDatasource _authDatasource;
  final NetworkService _networkService;

  AuthRepository({
    required AuthDatasource authDatasource,
    NetworkService? networkService,
  }) : _authDatasource = authDatasource,
       _networkService = networkService ?? NetworkService.instance;

  Future<AuthUser> register(String phoneNumber, String name) async {
    try {
      log('🚀 [AUTH_REPOSITORY] Starting user registration');
      log('📊 [AUTH_REPOSITORY] Phone: $phoneNumber, Name: $name');
      
      final request = RegisterRequest(phoneNumber: phoneNumber, name: name);
      log('📊 [AUTH_REPOSITORY] Created RegisterRequest: ${request.toJson()}');
      
      final response = await _authDatasource.register(request);
      log('✅ [AUTH_REPOSITORY] Received registration response');
      log('📊 [AUTH_REPOSITORY] Response userId: ${response.userId}');
      log('📊 [AUTH_REPOSITORY] Response message: ${response.message}');
      
      if (response.userId != null) {
        log('🎉 [AUTH_REPOSITORY] Registration successful, creating AuthUser');
        final user = AuthUser(
          userId: response.userId!,
          name: name,
          phoneNumber: phoneNumber,
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        );
        log('👤 [AUTH_REPOSITORY] Created user: ${user.toString()}');
        return user;
      } else {
        log('❌ [AUTH_REPOSITORY] Registration failed - no userId in response');
        throw Exception(response.message ?? 'Registration failed');
      }
    } catch (e, stackTrace) {
      log('💥 [AUTH_REPOSITORY] Registration error: $e');
      log('📊 [AUTH_REPOSITORY] Stack trace: $stackTrace');
      rethrow;
    }
  }

  Future<void> login(String phoneNumber) async {
    try {
      log('🚀 [AUTH_REPOSITORY] Starting user login');
      log('📊 [AUTH_REPOSITORY] Phone: $phoneNumber');
      
      final request = LoginRequest(phoneNumber: phoneNumber);
      log('📊 [AUTH_REPOSITORY] Created LoginRequest: ${request.toJson()}');
      
      final response = await _authDatasource.login(request);
      log('✅ [AUTH_REPOSITORY] Received login response');
      log('📊 [AUTH_REPOSITORY] Response otp: ${response.otp}');
      log('📊 [AUTH_REPOSITORY] Response message: ${response.message}');
      
      if (response.otp == null) {
        log('❌ [AUTH_REPOSITORY] Login failed - no OTP in response');
        throw Exception(response.message ?? 'Failed to send OTP');
      } else {
        log('🎉 [AUTH_REPOSITORY] Login successful - OTP sent');
      }
    } catch (e, stackTrace) {
      log('💥 [AUTH_REPOSITORY] Login error: $e');
      log('📊 [AUTH_REPOSITORY] Stack trace: $stackTrace');
      rethrow;
    }
  }

  Future<AuthUser> verifyOtp(String phoneNumber, String otp) async {
    try {
      log('🚀 [AUTH_REPOSITORY] Starting OTP verification');
      log('📊 [AUTH_REPOSITORY] Phone: $phoneNumber, OTP: $otp');
      
      final request = OtpVerificationRequest(phoneNumber: phoneNumber, otp: otp);
      log('📊 [AUTH_REPOSITORY] Created OtpVerificationRequest: ${request.toJson()}');
      
      final response = await _authDatasource.verifyOtp(request);
      log('✅ [AUTH_REPOSITORY] Received OTP verification response');
      log('📊 [AUTH_REPOSITORY] Response token: ${response.token != null ? 'Present' : 'Null'}');
      log('📊 [AUTH_REPOSITORY] Response userId: ${response.userId}');
      log('📊 [AUTH_REPOSITORY] Response message: ${response.message}');
      
      if (response.token != null && response.userId != null) {
        log('🎉 [AUTH_REPOSITORY] OTP verification successful');
        
        log('💾 [AUTH_REPOSITORY] Storing token');
        await AuthStorageService.instance.storeToken(response.token!);
        
        log('🔑 [AUTH_REPOSITORY] Updating network service auth token');
        _networkService.updateAuthToken(response.token);
        
        log('👤 [AUTH_REPOSITORY] Getting user profile');
        final userModel = await _authDatasource.getUserProfile();
        final user = _mapUserModelToEntity(userModel);
        
        log('💾 [AUTH_REPOSITORY] Storing user data');
        await _storeUser(user);
        
        log('🎉 [AUTH_REPOSITORY] OTP verification completed successfully');
        return user;
      } else {
        log('❌ [AUTH_REPOSITORY] OTP verification failed - missing token or userId');
        throw Exception(response.message ?? 'OTP verification failed');
      }
    } catch (e, stackTrace) {
      log('💥 [AUTH_REPOSITORY] OTP verification error: $e');
      log('📊 [AUTH_REPOSITORY] Stack trace: $stackTrace');
      rethrow;
    }
  }

  Future<AuthUser> getCurrentUser() async {
    final token = await getStoredToken();
    if (token == null) {
      throw Exception('No authentication token found');
    }
    
    _networkService.updateAuthToken(token);
    final userModel = await _authDatasource.getUserProfile();
    return _mapUserModelToEntity(userModel);
  }

  Future<void> logout() async {
    await clearStoredData();
    _networkService.updateAuthToken(null);
  }

  Future<String?> getStoredToken() async {
    return await AuthStorageService.instance.getToken();
  }

  Future<void> storeToken(String token) async {
    await AuthStorageService.instance.storeToken(token);
  }

  Future<void> clearStoredData() async {
    await AuthStorageService.instance.clearAllData();
  }

  Future<void> _storeUser(AuthUser user) async {
    final userData = {
      'userId': user.userId,
      'name': user.name,
      'phoneNumber': user.phoneNumber,
      'email': user.email,
      'createdAt': user.createdAt.toIso8601String(),
      'updatedAt': user.updatedAt.toIso8601String(),
    };
    await AuthStorageService.instance.storeUserData(userData);
  }

  AuthUser _mapUserModelToEntity(UserModel model) {
    return AuthUser(
      userId: model.userId,
      name: model.name,
      phoneNumber: model.phoneNumber,
      email: model.email,
      createdAt: model.createdAt,
      updatedAt: model.updatedAt ?? model.createdAt,
    );
  }
}