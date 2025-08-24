import 'package:hive_flutter/hive_flutter.dart';
import 'dart:developer';

class AuthStorageService {
  static AuthStorageService? _instance;
  static const String _authBoxName = 'auth_box';
  static const String _tokenKey = 'auth_token';
  static const String _userKey = 'user_data';

  late Box _authBox;

  AuthStorageService._internal();

  static AuthStorageService get instance {
    _instance ??= AuthStorageService._internal();
    return _instance!;
  }

  Future<void> initialize() async {
    try {
      log('🚀 [AUTH_STORAGE_SERVICE] Initializing Hive');
      await Hive.initFlutter();
      
      _authBox = await Hive.openBox(_authBoxName);
      log('✅ [AUTH_STORAGE_SERVICE] Hive initialized successfully');
    } catch (e, stackTrace) {
      log('❌ [AUTH_STORAGE_SERVICE] Failed to initialize Hive: $e');
      log('📊 [AUTH_STORAGE_SERVICE] Stack trace: $stackTrace');
      rethrow;
    }
  }

  Future<void> storeToken(String token) async {
    try {
      await _authBox.put(_tokenKey, token);
      log('✅ [AUTH_STORAGE_SERVICE] Token stored successfully');
    } catch (e) {
      log('❌ [AUTH_STORAGE_SERVICE] Failed to store token: $e');
      rethrow;
    }
  }

  Future<String?> getToken() async {
    try {
      final token = _authBox.get(_tokenKey) as String?;
      log('🔍 [AUTH_STORAGE_SERVICE] Retrieved token: ${token != null ? 'Present' : 'Null'}');
      return token;
    } catch (e) {
      log('❌ [AUTH_STORAGE_SERVICE] Failed to get token: $e');
      return null;
    }
  }

  Future<void> storeUserData(Map<String, dynamic> userData) async {
    try {
      await _authBox.put(_userKey, userData);
      log('✅ [AUTH_STORAGE_SERVICE] User data stored successfully');
    } catch (e) {
      log('❌ [AUTH_STORAGE_SERVICE] Failed to store user data: $e');
      rethrow;
    }
  }

  Future<Map<String, dynamic>?> getUserData() async {
    try {
      final userData = _authBox.get(_userKey) as Map<String, dynamic>?;
      log('🔍 [AUTH_STORAGE_SERVICE] Retrieved user data: ${userData != null ? 'Present' : 'Null'}');
      return userData;
    } catch (e) {
      log('❌ [AUTH_STORAGE_SERVICE] Failed to get user data: $e');
      return null;
    }
  }

  Future<void> clearAllData() async {
    try {
      await _authBox.clear();
      log('✅ [AUTH_STORAGE_SERVICE] All data cleared successfully');
    } catch (e) {
      log('❌ [AUTH_STORAGE_SERVICE] Failed to clear data: $e');
      rethrow;
    }
  }

  Future<void> removeToken() async {
    try {
      await _authBox.delete(_tokenKey);
      log('✅ [AUTH_STORAGE_SERVICE] Token removed successfully');
    } catch (e) {
      log('❌ [AUTH_STORAGE_SERVICE] Failed to remove token: $e');
      rethrow;
    }
  }

  Future<void> removeUserData() async {
    try {
      await _authBox.delete(_userKey);
      log('✅ [AUTH_STORAGE_SERVICE] User data removed successfully');
    } catch (e) {
      log('❌ [AUTH_STORAGE_SERVICE] Failed to remove user data: $e');
      rethrow;
    }
  }
}