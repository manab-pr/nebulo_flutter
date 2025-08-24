import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../viewmodels/auth_notifier.dart';
import '../../domain/entities/auth_entity.dart';
import '../../data/repositories/auth_repository_impl.dart';
import '../../data/datasources/auth_datasource.dart';

// Providers for datasource and repository
final authDatasourceProvider = Provider<AuthDatasource>((ref) {
  return AuthDatasource();
});

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  final authDatasource = ref.read(authDatasourceProvider);
  return AuthRepository(authDatasource: authDatasource);
});

// Auth state notifier provider
final authNotifierProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  final authRepository = ref.read(authRepositoryProvider);
  return AuthNotifier(authRepository);
});

// Convenience provider to check if user is authenticated
final isAuthenticatedProvider = Provider<bool>((ref) {
  final authState = ref.watch(authNotifierProvider);
  return authState.maybeWhen(
    authenticated: (user, token) => true,
    orElse: () => false,
  );
});

// Provider to get current user if authenticated
final currentUserProvider = Provider<AuthUser?>((ref) {
  final authState = ref.watch(authNotifierProvider);
  return authState.maybeWhen(
    authenticated: (user, token) => user,
    orElse: () => null,
  );
});