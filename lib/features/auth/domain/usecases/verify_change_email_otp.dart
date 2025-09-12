import 'package:coffee_start/core/resources/failure.dart';
import 'package:coffee_start/core/usecases/usecase.dart';
import 'package:coffee_start/features/auth/data/datasource/dto/auth.dart';
import 'package:coffee_start/features/auth/domain/repository/auth_repository.dart';
import 'package:dartz/dartz.dart';

class VerifyChangeEmailOtpUseCase
    implements UseCase<Either<Failure, MessageResponse>, ChangeEmailOtpDto> {
  final AuthRepository _authRepository;
  VerifyChangeEmailOtpUseCase(this._authRepository);

  @override
  Future<Either<Failure, MessageResponse>> call({ChangeEmailOtpDto? params}) {
    if (params == null) {
      throw ArgumentError('params cannot be null');
    }
    return _authRepository.verifyChangeEmail(params);
  }
}
