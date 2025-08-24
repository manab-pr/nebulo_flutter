import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/usecases/register_user_usecase.dart';
import '../../domain/usecases/login_user_usecase.dart';
import '../../domain/usecases/verify_otp_usecase.dart';
import '../../domain/usecases/get_current_user_usecase.dart';
import '../../domain/usecases/logout_user_usecase.dart';
import 'auth_state.dart';

class AuthViewmodel extends StateNotifier<AuthState> {
  final RegisterUserUsecase _registerUserUsecase;
  final LoginUserUsecase _loginUserUsecase;
  final VerifyOtpUsecase _verifyOtpUsecase;
  final GetCurrentUserUsecase _getCurrentUserUsecase;
  final LogoutUserUsecase _logoutUserUsecase;

  AuthViewmodel(
    this._registerUserUsecase,
    this._loginUserUsecase,
    this._verifyOtpUsecase,
    this._getCurrentUserUsecase,
    this._logoutUserUsecase,
  ) : super(const AuthInitial()) {
    _checkAuthStatus();
  }

  Future<void> _checkAuthStatus() async {
    try {
      state = const AuthLoading();
      final user = await _getCurrentUserUsecase.execute();
      state = AuthAuthenticated(user, ''); // Token is stored securely
    } catch (e) {
      state = const AuthUnauthenticated();
    }
  }

  Future<void> register(String phoneNumber, String name) async {
    try {
      state = const AuthLoading();
      await _registerUserUsecase.execute(phoneNumber, name);
      state = AuthOtpSent(phoneNumber);
    } catch (e) {
      state = AuthError(e.toString());
    }
  }

  Future<void> login(String phoneNumber) async {
    try {
      state = const AuthLoading();
      await _loginUserUsecase.execute(phoneNumber);
      state = AuthOtpSent(phoneNumber);
    } catch (e) {
      state = AuthError(e.toString());
    }
  }

  Future<void> verifyOtp(String phoneNumber, String otp) async {
    try {
      state = const AuthLoading();
      final user = await _verifyOtpUsecase.execute(phoneNumber, otp);
      state = AuthAuthenticated(user, ''); // Token is stored securely
    } catch (e) {
      state = AuthError(e.toString());
    }
  }

  Future<void> logout() async {
    try {
      state = const AuthLoading();
      await _logoutUserUsecase.execute();
      state = const AuthUnauthenticated();
    } catch (e) {
      state = AuthError(e.toString());
    }
  }

  void clearError() {
    if (state is AuthError) {
      state = const AuthUnauthenticated();
    }
  }
}