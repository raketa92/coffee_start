import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:coffee_start/core/resources/data_state.dart';
import 'package:coffee_start/features/products/domain/entities/product.dart';
import 'package:coffee_start/features/search/domain/usecases/search_products.dart';
import 'package:coffee_start/features/search/domain/usecases/search_shops.dart';
import 'package:coffee_start/features/shops/domain/entities/shop.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'search_event.dart';
part 'search_state.dart';
part 'search_bloc.freezed.dart';

class SearchBloc extends Bloc<SearchEvent, SearchState> {
  final SearchProductsUseCase _productsUseCase;
  final SearchShopsUseCase _shopsUseCase;
  SearchBloc(this._productsUseCase, this._shopsUseCase)
      : super(const _Initial()) {
    on<_SearchProducts>(onProductsSearch);
    on<_SearchShops>(onShopsSearch);
  }

  FutureOr<void> onProductsSearch(
      _SearchProducts event, Emitter<SearchState> emit) async {
    try {
      emit(const SearchState.loading());
      final dataState = await _productsUseCase(params: event.name);
      if (dataState is DataSuccess && dataState.data!.isNotEmpty) {
        emit(SearchState.productsFound(products: dataState.data!));
      } else if (dataState is DataFailed) {
        print('Search Products Failed:');
        emit(SearchState.error(dataState.error!.response?.data['message'] ??
            'Search Products Failed'));
      } else {
        emit(const SearchState.error('onProductsSearch Unhandled case'));
      }
    } catch (error, stackTrace) {
      print('Search Products Error: $error\n$stackTrace');
      emit(const SearchState.error('Search Products Error'));
    }
  }

  FutureOr<void> onShopsSearch(
      _SearchShops event, Emitter<SearchState> emit) async {
    try {
      emit(const SearchState.loading());
      final dataState = await _shopsUseCase(params: event.name);
      if (dataState is DataSuccess && dataState.data!.isNotEmpty) {
        emit(SearchState.shopsFound(shops: dataState.data!));
      } else if (dataState is DataFailed) {
        print('Search Shops Failed:');
        emit(SearchState.error(dataState.error!.response?.data['message'] ??
            'Search Shops Failed'));
      } else {
        emit(const SearchState.error('onProductsSearch Unhandled case'));
      }
    } catch (error, stackTrace) {
      print('Search Shops Error: $error\n$stackTrace');
      emit(const SearchState.error('Search Shops Error'));
    }
  }
}
