import 'package:coffee_start/core/resources/data_state.dart';
import 'package:coffee_start/core/usecases/usecase.dart';
import 'package:coffee_start/features/search/domain/repository/search_repository.dart';
import 'package:coffee_start/features/shops/domain/entities/shop.dart';

class SearchShopsUseCase
    implements UseCase<DataState<List<ShopEntity>>, String> {
  final SearchRepository _searchRepository;

  SearchShopsUseCase(this._searchRepository);

  @override
  Future<DataState<List<ShopEntity>>> call({String? params}) {
    if (params == null) {
      throw ArgumentError('params cannot be null');
    }
    return _searchRepository.searchShops(params);
  }
}
