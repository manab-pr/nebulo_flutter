import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'dart:developer';
import 'package:nebulo/pages/auth/data/repositories/auth_repository_impl.dart';
import '../../domain/entities/auth_entity.dart';

class AuthNotifier extends StateNotifier<AuthState> {
  final AuthRepository _authRepository;

  AuthNotifier(this._authRepository) : super(const AuthState.initial()) {
    _checkAuthStatus();
  }

  Future<void> _checkAuthStatus() async {
    try {
      state = const AuthState.loading();
      final token = await _authRepository.getStoredToken();
      
      if (token != null) {
        final user = await _authRepository.getCurrentUser();
        state = AuthState.authenticated(user, token);
      } else {
        state = const AuthState.unauthenticated();
      }
    } catch (e) {
      state = const AuthState.unauthenticated();
    }
  }

  Future<void> register(String phoneNumber, String name) async {
    try {
      log('🚀 [AUTH_NOTIFIER] Starting registration flow');
      log('📊 [AUTH_NOTIFIER] Phone: $phoneNumber, Name: $name');
      
      state = const AuthState.loading();
      log('🔄 [AUTH_NOTIFIER] State set to loading');
      
      final user = await _authRepository.register(phoneNumber, name);
      log('✅ [AUTH_NOTIFIER] Registration successful');
      log('📊 [AUTH_NOTIFIER] User created: ${user.toString()}');
      
      state = AuthState.otpSent(phoneNumber);
      log('📱 [AUTH_NOTIFIER] State set to OTP sent');
    } catch (e, stackTrace) {
      log('❌ [AUTH_NOTIFIER] Registration failed');
      log('💥 [AUTH_NOTIFIER] Error: $e');
      log('📊 [AUTH_NOTIFIER] Stack trace: $stackTrace');
      state = AuthState.error(e.toString());
      log('🚫 [AUTH_NOTIFIER] State set to error: ${e.toString()}');
    }
  }

  Future<void> login(String phoneNumber) async {
    try {
      log('🚀 [AUTH_NOTIFIER] Starting login flow');
      log('📊 [AUTH_NOTIFIER] Phone: $phoneNumber');
      
      state = const AuthState.loading();
      log('🔄 [AUTH_NOTIFIER] State set to loading');
      
      await _authRepository.login(phoneNumber);
      log('✅ [AUTH_NOTIFIER] Login successful');
      
      state = AuthState.otpSent(phoneNumber);
      log('📱 [AUTH_NOTIFIER] State set to OTP sent');
    } catch (e, stackTrace) {
      log('❌ [AUTH_NOTIFIER] Login failed');
      log('💥 [AUTH_NOTIFIER] Error: $e');
      log('📊 [AUTH_NOTIFIER] Stack trace: $stackTrace');
      state = AuthState.error(e.toString());
      log('🚫 [AUTH_NOTIFIER] State set to error: ${e.toString()}');
    }
  }

  Future<void> verifyOtp(String phoneNumber, String otp) async {
    try {
      log('🚀 [AUTH_NOTIFIER] Starting OTP verification flow');
      log('📊 [AUTH_NOTIFIER] Phone: $phoneNumber, OTP: $otp');
      
      state = const AuthState.loading();
      log('🔄 [AUTH_NOTIFIER] State set to loading');
      
      final user = await _authRepository.verifyOtp(phoneNumber, otp);
      log('✅ [AUTH_NOTIFIER] OTP verification successful');
      log('📊 [AUTH_NOTIFIER] User: ${user.toString()}');
      
      final token = await _authRepository.getStoredToken();
      log('🔑 [AUTH_NOTIFIER] Retrieved stored token: ${token != null ? 'Present' : 'Null'}');
      
      state = AuthState.authenticated(user, token!);
      log('✅ [AUTH_NOTIFIER] State set to authenticated');
    } catch (e, stackTrace) {
      log('❌ [AUTH_NOTIFIER] OTP verification failed');
      log('💥 [AUTH_NOTIFIER] Error: $e');
      log('📊 [AUTH_NOTIFIER] Stack trace: $stackTrace');
      state = AuthState.error(e.toString());
      log('🚫 [AUTH_NOTIFIER] State set to error: ${e.toString()}');
    }
  }

  Future<void> logout() async {
    try {
      state = const AuthState.loading();
      await _authRepository.logout();
      state = const AuthState.unauthenticated();
    } catch (e) {
      state = AuthState.error(e.toString());
    }
  }

  void clearError() {
    state.whenOrNull(
      error: (message) => state = const AuthState.unauthenticated(),
    );
  }
}