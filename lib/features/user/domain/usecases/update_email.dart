import 'package:coffee_start/core/resources/failure.dart';
import 'package:coffee_start/core/usecases/usecase.dart';
import 'package:coffee_start/features/user/data/datasource/dto/user.dart';
import 'package:coffee_start/features/user/domain/repository/user_repository.dart';
import 'package:dartz/dartz.dart';

class UpdateEmailUseCase
    implements UseCaseEither<ResponseMessage, UpdateEmailDto> {
  final UserRepository _userRepository;
  UpdateEmailUseCase(this._userRepository);

  @override
  Future<Either<Failure, ResponseMessage>> call({UpdateEmailDto? params}) {
    if (params == null) {
      throw ArgumentError('params cannot be null');
    }
    return _userRepository.updateEmail(params);
  }
}
