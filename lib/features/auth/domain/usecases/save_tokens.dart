import 'package:coffee_start/core/usecases/usecase.dart';
import 'package:coffee_start/features/auth/data/datasource/dto/auth.dart';
import 'package:coffee_start/features/auth/domain/repository/auth_repository.dart';

class SaveTokensUseCase implements UseCase<void, TokensDto> {
  final AuthRepository _authRepository;
  SaveTokensUseCase(this._authRepository);

  @override
  Future<void> call({TokensDto? params}) {
    if (params == null) {
      throw ArgumentError('params cannot be null');
    }
    return _authRepository.saveTokens(params);
  }
}
