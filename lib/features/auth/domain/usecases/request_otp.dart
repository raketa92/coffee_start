import 'package:coffee_start/core/resources/data_state.dart';
import 'package:coffee_start/core/usecases/usecase.dart';
import 'package:coffee_start/features/auth/data/datasource/dto/auth.dart';
import 'package:coffee_start/features/auth/domain/repository/auth_repository.dart';

class RequestOtpUseCase
    implements UseCase<DataState<AuthResponseDto>, RequestOtpDto> {
  final AuthRepository _authRepository;
  RequestOtpUseCase(this._authRepository);

  @override
  Future<DataState<AuthResponseDto>> call({RequestOtpDto? params}) {
    if (params == null) {
      throw ArgumentError('params cannot be null');
    }
    return _authRepository.requestOtp(params);
  }
}
