import 'package:coffee_start/core/resources/data_state.dart';
import 'package:coffee_start/core/usecases/usecase.dart';
import 'package:coffee_start/features/auth/domain/repository/auth_repository.dart';

class LogoutUseCase implements UseCase<DataState<void>, void> {
  final AuthRepository _authRepository;
  LogoutUseCase(this._authRepository);

  @override
  Future<DataState<void>> call({void params}) {
    return _authRepository.logout();
  }
}
