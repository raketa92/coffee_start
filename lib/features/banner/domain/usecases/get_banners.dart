import 'package:coffee_start/core/resources/data_state.dart';
import 'package:coffee_start/core/usecases/usecase.dart';
import 'package:coffee_start/features/banner/domain/entities/banner.dart';
import 'package:coffee_start/features/banner/domain/repository/banner_repository.dart';

class GetBannersUseCase
    implements UseCase<DataState<List<BannerEntity>>, void> {
  final BannerRepository _bannerRepository;

  GetBannersUseCase(this._bannerRepository);

  @override
  Future<DataState<List<BannerEntity>>> call({void params}) {
    return _bannerRepository.getBanners();
  }
}
