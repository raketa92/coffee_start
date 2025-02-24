import 'package:coffee_start/core/resources/data_state.dart';
import 'package:coffee_start/features/banner/domain/entities/banner.dart';

abstract class BannerRepository {
  Future<DataState<List<BannerEntity>>> getBanners();
}
