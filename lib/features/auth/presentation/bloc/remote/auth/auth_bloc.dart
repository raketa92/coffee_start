import 'dart:async';

import 'package:coffee_start/core/resources/data_state.dart';
import 'package:coffee_start/features/auth/data/datasource/dto/auth.dart';
import 'package:coffee_start/features/auth/domain/usecases/logout.dart';
import 'package:coffee_start/features/auth/domain/usecases/refresh_token.dart';
import 'package:coffee_start/features/auth/domain/usecases/save_tokens.dart';
import 'package:coffee_start/features/auth/domain/usecases/sign_in.dart';
import 'package:coffee_start/features/auth/domain/usecases/sign_up.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';

part 'auth_event.dart';
part 'auth_state.dart';
part 'auth_bloc.freezed.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> with HydratedMixin {
  final SignUpUseCase _signUpUseCase;
  final SignInUseCase _signInUseCase;
  final LogoutUseCase _logoutUseCase;
  final RefreshTokenUseCase _refreshTokenUseCase;
  final SaveTokensUseCase _saveTokensUseCase;
  AuthBloc(this._logoutUseCase, this._refreshTokenUseCase, this._signInUseCase,
      this._signUpUseCase, this._saveTokensUseCase)
      : super(const _Initial()) {
    on<_SignUp>(onSignUp);
    on<_SignIn>(onSignIn);
    on<_Logout>(onLogout);
    on<_RefreshToken>(onRefreshToken);
  }

  FutureOr<void> onSignUp(_SignUp event, Emitter<AuthState> emit) async {
    try {
      emit(const AuthState.loading());
      final dataState = await _signUpUseCase(params: event.signUpDto);
      if (dataState is DataSuccess && dataState.data != null) {
        final userData = dataState.data!.user;
        final tokens = TokensDto(
            accessToken: dataState.data!.accessToken,
            refreshToken: dataState.data!.refreshToken);
        await _saveTokensUseCase(params: tokens);

        emit(AuthState.authenticated(
          guid: userData.guid,
          phone: userData.phone,
          gender: userData.gender,
          role: userData.role,
          isVerified: userData.isVerified,
          isActive: userData.isActive,
          email: userData.email,
          userName: userData.userName,
          firstName: userData.firstName,
          lastName: userData.lastName,
        ));
      } else if (dataState is DataFailed) {
        print('Sign up Failed:');
        emit(AuthState.error(
            dataState.error!.response?.data['message'] ?? 'Sign up Failed'));
      } else {
        emit(const AuthState.error('onSignUp Unhandled case'));
      }
    } catch (error, stackTrace) {
      print('SignUp Error: $error\n$stackTrace');
      emit(const AuthState.error(
          'An unexpected error occurred onSignUp. Please try again.'));
    }
  }

  FutureOr<void> onSignIn(_SignIn event, Emitter<AuthState> emit) async {
    try {
      emit(const AuthState.loading());
      final dataState = await _signInUseCase(params: event.signInDto);
      if (dataState is DataSuccess && dataState.data != null) {
        final tokens = TokensDto(
            accessToken: dataState.data!.accessToken,
            refreshToken: dataState.data!.refreshToken);
        await _saveTokensUseCase(params: tokens);

        emit(AuthState.authenticated(
          guid: dataState.data!.user.guid,
          phone: dataState.data!.user.phone,
          gender: dataState.data!.user.gender,
          role: dataState.data!.user.role,
          isVerified: dataState.data!.user.isVerified,
          isActive: dataState.data!.user.isActive,
          email: dataState.data!.user.email,
          userName: dataState.data!.user.userName,
          firstName: dataState.data!.user.firstName,
          lastName: dataState.data!.user.lastName,
        ));
      } else if (dataState is DataFailed) {
        print('Sign in Failed:');
        print(dataState.error?.response?.data['message']);
        emit(AuthState.error(
            dataState.error?.response?.data['message'] ?? 'Sign in Failed'));
      } else {
        emit(const AuthState.error('onSignIn Unhandled case'));
      }
    } catch (error, stackTrace) {
      print('SignIp Error: $error\n$stackTrace');
      emit(const AuthState.error(
          'An unexpected error occurred onSignIp. Please try again.'));
    }
  }

  FutureOr<void> onLogout(void event, Emitter<AuthState> emit) async {
    try {
      emit(const AuthState.loading());
      final dataState = await _logoutUseCase();
      if (dataState is DataSuccess) {
        emit(const AuthState.unauthenticated());
      } else if (dataState is DataFailed) {
        print('Logout Failed:');
        print(dataState.error?.response);
        emit(AuthState.error(dataState.error?.message ?? 'Logout Failed'));
      } else {
        emit(const AuthState.error('Logout Unhandled case'));
      }
    } catch (error, stackTrace) {
      print('Logout Error: $error\n$stackTrace');
      emit(const AuthState.error(
          'An unexpected error occurred Logout. Please try again.'));
    }
  }

  FutureOr<void> onRefreshToken(
      _RefreshToken event, Emitter<AuthState> emit) async {
    try {
      emit(const AuthState.loading());
      final dataState = await _refreshTokenUseCase(params: event.refreshToken);
      if (dataState is DataSuccess && dataState.data != null) {
        emit(const AuthState.tokenRenewed());
      } else if (dataState is DataFailed) {
        print('RefreshToken Failed:');
        print(dataState.error?.response);
        emit(
            AuthState.error(dataState.error?.message ?? 'RefreshToken Failed'));
      } else {
        emit(const AuthState.error('RefreshToken Unhandled case'));
      }
    } catch (error, stackTrace) {
      print('RefreshToken Error: $error\n$stackTrace');
      emit(const AuthState.error(
          'An unexpected error occurred RefreshToken. Please try again.'));
    }
  }

  @override
  AuthState? fromJson(Map<String, dynamic> json) {
    if (json.containsKey('guid')) {
      return AuthState.authenticated(
          guid: json['guid'],
          phone: json['phone'],
          gender: json['gender'],
          role: json['role'],
          isVerified: json['isVerified'],
          isActive: json['isActive'],
          email: json['email'],
          userName: json['userName'],
          firstName: json['firstName'],
          lastName: json['lastName']);
    }
    return const AuthState.unauthenticated();
  }

  @override
  Map<String, dynamic>? toJson(AuthState state) {
    try {
      return state.maybeMap(
        authenticated: (state) => {
          'guid': state.guid,
          'phone': state.phone,
          'gender': state.gender,
          'role': state.role,
          'isVerified': state.isVerified,
          'isActive': state.isActive,
          'email': state.email,
          'userName': state.userName,
          'firstName': state.firstName,
          'lastName': state.lastName,
        },
        orElse: () => null,
      );
    } catch (_) {
      return null;
    }
  }
}
