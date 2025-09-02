import 'package:coffee_start/core/resources/failure.dart';
import 'package:coffee_start/core/usecases/usecase.dart';
import 'package:coffee_start/features/user/data/datasource/dto/user.dart';
import 'package:coffee_start/features/user/domain/repository/user_repository.dart';
import 'package:dartz/dartz.dart';

class UpdatePasswordUseCase
    implements UseCaseEither<ResponseMessage, UpdatePasswordDto> {
  final UserRepository _userRepository;
  UpdatePasswordUseCase(this._userRepository);

  @override
  Future<Either<Failure, ResponseMessage>> call({UpdatePasswordDto? params}) {
    if (params == null) {
      throw ArgumentError('params cannot be null');
    }
    return _userRepository.updatePassword(params);
  }
}
