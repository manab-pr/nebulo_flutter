import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_entity.freezed.dart';

@freezed
class AuthUser with _$AuthUser {
  const factory AuthUser({
    required String userId,
    required String name,
    required String phoneNumber,
    String? email,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _AuthUser;
}

@freezed
class AuthState with _$AuthState {
  const factory AuthState.initial() = _Initial;
  const factory AuthState.loading() = _Loading;
  const factory AuthState.authenticated(AuthUser user, String token) = _Authenticated;
  const factory AuthState.unauthenticated() = _Unauthenticated;
  const factory AuthState.otpSent(String phoneNumber) = _OtpSent;
  const factory AuthState.error(String message) = _Error;
}