part of 'search_bloc.dart';

@freezed
class SearchState with _$SearchState {
  const factory SearchState.initial() = _Initial;
  const factory SearchState.loading() = _Loading;
  const factory SearchState.error(String error) = _Error;
  const factory SearchState.productsFound(
      {required List<ProductEntity> products}) = _ProductsFound;
  const factory SearchState.shopsFound({required List<ShopEntity> shops}) =
      _ShopsFound;
}
