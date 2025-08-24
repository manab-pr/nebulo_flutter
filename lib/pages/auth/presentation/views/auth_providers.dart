import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/datasources/auth_datasource.dart';
import '../../data/repositories/auth_repository_impl.dart';
import '../../domain/usecases/register_user_usecase.dart';
import '../../domain/usecases/login_user_usecase.dart';
import '../../domain/usecases/verify_otp_usecase.dart';
import '../../domain/usecases/get_current_user_usecase.dart';
import '../../domain/usecases/logout_user_usecase.dart';
import '../../domain/entities/auth_entity.dart' as entity;
import 'auth_viewmodel.dart';
import 'auth_state.dart';

// Providers for datasource and repository
final authDatasourceProvider = Provider<AuthDatasource>((ref) {
  return AuthDatasource();
});

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  final authDatasource = ref.read(authDatasourceProvider);
  return AuthRepository(authDatasource: authDatasource);
});

// Usecase providers
final registerUserUsecaseProvider = Provider<RegisterUserUsecase>((ref) {
  final repository = ref.read(authRepositoryProvider);
  return RegisterUserUsecase(repository);
});

final loginUserUsecaseProvider = Provider<LoginUserUsecase>((ref) {
  final repository = ref.read(authRepositoryProvider);
  return LoginUserUsecase(repository);
});

final verifyOtpUsecaseProvider = Provider<VerifyOtpUsecase>((ref) {
  final repository = ref.read(authRepositoryProvider);
  return VerifyOtpUsecase(repository);
});

final getCurrentUserUsecaseProvider = Provider<GetCurrentUserUsecase>((ref) {
  final repository = ref.read(authRepositoryProvider);
  return GetCurrentUserUsecase(repository);
});

final logoutUserUsecaseProvider = Provider<LogoutUserUsecase>((ref) {
  final repository = ref.read(authRepositoryProvider);
  return LogoutUserUsecase(repository);
});

// Auth viewmodel provider
final authViewmodelProvider = StateNotifierProvider<AuthViewmodel, AuthState>((ref) {
  return AuthViewmodel(
    ref.read(registerUserUsecaseProvider),
    ref.read(loginUserUsecaseProvider),
    ref.read(verifyOtpUsecaseProvider),
    ref.read(getCurrentUserUsecaseProvider),
    ref.read(logoutUserUsecaseProvider),
  );
});

// Convenience provider to check if user is authenticated
final isAuthenticatedProvider = Provider<bool>((ref) {
  final authState = ref.watch(authViewmodelProvider);
  return authState is AuthAuthenticated;
});

// Provider to get current user if authenticated
final currentUserProvider = Provider<entity.AuthUser?>((ref) {
  final authState = ref.watch(authViewmodelProvider);
  if (authState is AuthAuthenticated) {
    return authState.user;
  }
  return null;
});