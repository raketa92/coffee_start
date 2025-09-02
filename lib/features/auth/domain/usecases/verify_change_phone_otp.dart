import 'package:coffee_start/core/resources/failure.dart';
import 'package:coffee_start/core/usecases/usecase.dart';
import 'package:coffee_start/features/auth/data/datasource/dto/auth.dart';
import 'package:coffee_start/features/auth/domain/repository/auth_repository.dart';
import 'package:dartz/dartz.dart';

class VerifyChangePhoneOtpUseCase
    implements UseCase<Either<Failure, AuthResponseDto>, ChangePhoneOtpDto> {
  final AuthRepository _authRepository;
  VerifyChangePhoneOtpUseCase(this._authRepository);

  @override
  Future<Either<Failure, AuthResponseDto>> call({ChangePhoneOtpDto? params}) {
    if (params == null) {
      throw ArgumentError('params cannot be null');
    }
    return _authRepository.verifyChangePhoneOtp(params);
  }
}
