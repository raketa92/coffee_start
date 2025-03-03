import 'package:coffee_start/core/resources/data_state.dart';
import 'package:coffee_start/core/usecases/usecase.dart';
import 'package:coffee_start/features/products/domain/entities/product.dart';
import 'package:coffee_start/features/search/domain/repository/search_repository.dart';

class SearchProductsUseCase
    implements UseCase<DataState<List<ProductEntity>>, String> {
  final SearchRepository _searchRepository;

  SearchProductsUseCase(this._searchRepository);

  @override
  Future<DataState<List<ProductEntity>>> call({String? params}) {
    if (params == null) {
      throw ArgumentError('params cannot be null');
    }
    return _searchRepository.searchProducts(params);
  }
}
