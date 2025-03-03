part of 'search_bloc.dart';

@freezed
class SearchEvent with _$SearchEvent {
  const factory SearchEvent.searchProducts(String name) = _SearchProducts;
  const factory SearchEvent.searchShops(String name) = _SearchShops;
}
