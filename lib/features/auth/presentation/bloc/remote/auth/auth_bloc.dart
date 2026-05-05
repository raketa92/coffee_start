// ignore_for_file: library_private_types_in_public_api

import 'dart:async';

import 'package:coffee_start/core/resources/api_error_mapper.dart';
import 'package:coffee_start/core/resources/data_state.dart';
import 'package:coffee_start/features/auth/data/datasource/dto/auth.dart';
import 'package:coffee_start/features/auth/domain/usecases/logout.dart';
import 'package:coffee_start/features/auth/domain/usecases/refresh_token.dart';
import 'package:coffee_start/features/auth/domain/usecases/request_otp.dart';
import 'package:coffee_start/features/auth/domain/usecases/save_tokens.dart';
import 'package:coffee_start/features/auth/domain/usecases/sign_in.dart';
import 'package:coffee_start/features/auth/domain/usecases/sign_up.dart';
import 'package:coffee_start/features/auth/domain/usecases/verify_change_email_otp.dart';
import 'package:coffee_start/features/auth/domain/usecases/verify_change_password_otp.dart';
import 'package:coffee_start/features/auth/domain/usecases/verify_change_phone_otp.dart';
import 'package:coffee_start/features/auth/domain/usecases/verify_otp.dart';
import 'package:coffee_start/features/user/data/model/user.dart';
import 'package:coffee_start/features/user/domain/entities/user.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';

part 'auth_event.dart';
part 'auth_state.dart';
part 'auth_bloc.freezed.dart';

class AuthBloc extends HydratedBloc<AuthEvent, AuthState> {
  final SignUpUseCase _signUpUseCase;
  final SignInUseCase _signInUseCase;
  final LogoutUseCase _logoutUseCase;
  final RefreshTokenUseCase _refreshTokenUseCase;
  final SaveTokensUseCase _saveTokensUseCase;
  final VerifyOtpUseCase _verifyOtpUseCase;
  final VerifyChangePhoneOtpUseCase _verifyChangePhoneOtpUseCase;
  final VerifyChangePasswordOtpUseCase _verifyChangePasswordOtpUseCase;
  final VerifyChangeEmailOtpUseCase _verifyChangeEmailOtpUseCase;
  final RequestOtpUseCase _requestOtpUseCase;
  AuthBloc(
      this._logoutUseCase,
      this._refreshTokenUseCase,
      this._signInUseCase,
      this._signUpUseCase,
      this._saveTokensUseCase,
      this._verifyOtpUseCase,
      this._verifyChangePhoneOtpUseCase,
      this._verifyChangePasswordOtpUseCase,
      this._verifyChangeEmailOtpUseCase,
      this._requestOtpUseCase)
      : super(const _Initial()) {
    on<_SignUp>(onSignUp);
    on<_SignIn>(onSignIn);
    on<_Logout>(onLogout);
    on<_RefreshToken>(onRefreshToken);
    on<_VerifyOtp>(onVerifyOtp);
    on<_VerifyChangePhoneOtp>(onVerifyChangePhoneOtp);
    on<_VerifyChangePasswordOtp>(onVerifyChangePasswordOtp);
    on<_VerifyChangeEmailOtp>(onVerifyChangeEmailOtp);
    on<_RequestOtp>(onRequestOtp);
    on<_SetUser>(onSetUser);
  }

  FutureOr<void> onSignUp(_SignUp event, Emitter<AuthState> emit) async {
    try {
      emit(const AuthState.loading());
      final dataState = await _signUpUseCase(params: event.signUpDto);
      if (dataState is DataSuccess && dataState.data != null) {
        final userData = dataState.data!.user;
        emit(AuthState.registered(user: UserModel.toEntity(userData)));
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
            user: UserModel.toEntity(dataState.data!.user)));
      } else if (dataState is DataFailed) {
        print('Sign in Failed:');
        print(dataState.error?.response?.data['message']);
        if (dataState.error?.response?.data['message'] == 'User not verified') {
          emit(const AuthState.unverified());
          return;
        }
        emit(AuthState.error(
            dataState.error?.response?.data['message'] ?? 'Sign in Failed'));
      } else {
        emit(const AuthState.error('onSignIn Unhandled case'));
      }
    } catch (error, stackTrace) {
      print('SignIn Error: $error\n$stackTrace');
      emit(const AuthState.error(
          'An unexpected error occurred onSignIn. Please try again.'));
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

  FutureOr<void> onVerifyOtp(_VerifyOtp event, Emitter<AuthState> emit) async {
    emit(const AuthState.loading());
    final r = await _verifyOtpUseCase(params: event.verifyOtpDto);
    await r.fold((l) async => emit(AuthState.error(failureMessage(l))),
        (res) async {
      final tokens = TokensDto(
          accessToken: res.accessToken, refreshToken: res.refreshToken);
      await _saveTokensUseCase(params: tokens);
      emit(AuthState.authenticated(user: UserModel.toEntity(res.user)));
    });
  }

  FutureOr<void> onVerifyChangePhoneOtp(
      _VerifyChangePhoneOtp event, Emitter<AuthState> emit) async {
    emit(const AuthState.loading());
    final r = await _verifyChangePhoneOtpUseCase(params: event.dto);
    await r.fold<Future<void>>(
        (fail) async => emit(AuthState.error(failureMessage(fail))),
        (res) async {
      final tokens = TokensDto(
          accessToken: res.accessToken, refreshToken: res.refreshToken);
      await _saveTokensUseCase(params: tokens);
      emit(AuthState.authenticated(user: UserModel.toEntity(res.user)));
    });
  }

  FutureOr<void> onVerifyChangePasswordOtp(
      _VerifyChangePasswordOtp event, Emitter<AuthState> emit) async {
    emit(const AuthState.loading());
    final r = await _verifyChangePasswordOtpUseCase(params: event.dto);
    await r.fold<Future<void>>(
        (l) async => emit(AuthState.error(failureMessage(l))), (res) async {
      final tokens = TokensDto(
          accessToken: res.accessToken, refreshToken: res.refreshToken);
      await _saveTokensUseCase(params: tokens);
      emit(AuthState.authenticated(user: UserModel.toEntity(res.user)));
    });
  }

  FutureOr<void> onVerifyChangeEmailOtp(
      _VerifyChangeEmailOtp event, Emitter<AuthState> emit) async {
    final current = state;
    UserEntity? user;
    current.maybeWhen(authenticated: (u) => user = u, orElse: () {});
    if (user == null) {
      emit(const AuthState.error('Not authenticated'));
      return;
    }
    emit(const AuthState.loading());
    final r = await _verifyChangeEmailOtpUseCase(params: event.dto);
    await r.fold<Future<void>>(
        (l) async => emit(AuthState.error(failureMessage(l))), (_) async {
      final updated = user!.copyWith(email: event.dto.email);
      emit(AuthState.authenticated(user: updated));
    });
  }

  FutureOr<void> onRequestOtp(
      _RequestOtp event, Emitter<AuthState> emit) async {
    try {
      emit(const AuthState.loading());
      final dataState = await _requestOtpUseCase(params: event.requestOtpDto);
      if (dataState is DataSuccess && dataState.data != null) {
        emit(const AuthState.unauthenticated());
      } else if (dataState is DataFailed) {
        print('Request OTP Failed:');
        print(dataState.error?.response?.data['message']);
        emit(AuthState.error(dataState.error?.response?.data['message'] ??
            'Request OTP Failed'));
      } else {
        emit(const AuthState.error('onRequestOtp Unhandled case'));
      }
    } catch (error, stackTrace) {
      print('Request OTP Error: $error\n$stackTrace');
      emit(const AuthState.error(
          'An unexpected error occurred onRequestOtp. Please try again.'));
    }
  }

  void onSetUser(_SetUser event, Emitter<AuthState> emit) async {
    emit(AuthState.authenticated(user: event.user));
  }

  @override
  AuthState? fromJson(Map<String, dynamic> json) {
    if (json.containsKey('guid')) {
      return AuthState.authenticated(
          user: UserEntity(
              guid: json['guid'],
              phone: json['phone'],
              gender: json['gender'],
              role: json['role'],
              isVerified: json['isVerified'],
              isActive: json['isActive'],
              email: json['email'],
              userName: json['userName'],
              firstName: json['firstName'],
              lastName: json['lastName'],
              lastLogin: DateTime.parse(json['lastLogin'])));
    }
    return const AuthState.unauthenticated();
  }

  @override
  Map<String, dynamic>? toJson(AuthState state) {
    try {
      return state.maybeMap(
        authenticated: (state) => {
          'guid': state.user.guid,
          'phone': state.user.phone,
          'gender': state.user.gender,
          'role': state.user.role,
          'isVerified': state.user.isVerified,
          'isActive': state.user.isActive,
          'email': state.user.email,
          'userName': state.user.userName,
          'firstName': state.user.firstName,
          'lastName': state.user.lastName,
          'lastLogin': state.user.lastLogin.toIso8601String(),
        },
        unauthenticated: (_) => {},
        orElse: () => null,
      );
    } catch (e) {
      print(e);
      return state.maybeMap(unauthenticated: (_) => {}, orElse: () => {});
    }
  }
}
