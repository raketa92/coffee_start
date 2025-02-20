part of 'auth_bloc.dart';

@freezed
class AuthState with _$AuthState {
  const factory AuthState.initial() = _Initial;
  const factory AuthState.loading() = _Loading;
  const factory AuthState.authenticated(
      {required String guid,
      String? email,
      String? userName,
      String? firstName,
      String? lastName,
      String? gender,
      required String phone,
      required String role,
      required bool isVerified,
      required bool isActive}) = _Authenticated;
  const factory AuthState.unauthenticated() = _Unauthenticated;
  const factory AuthState.tokenRenewed() = _TokenRenewed;
  const factory AuthState.error(String error) = _Error;
}
