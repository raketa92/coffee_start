import 'dart:io';

import 'package:coffee_start/core/api_service/api_service.dart';
import 'package:coffee_start/core/resources/data_state.dart';
import 'package:coffee_start/features/products/data/models/product.dart';
import 'package:coffee_start/features/products/domain/entities/product.dart';
import 'package:coffee_start/features/search/data/datasource/remote/search_api_service.dart';
import 'package:coffee_start/features/search/domain/repository/search_repository.dart';
import 'package:coffee_start/features/shops/data/models/shop.dart';
import 'package:coffee_start/features/shops/domain/entities/shop.dart';
import 'package:dio/dio.dart';

class SearchRepositoryImpl implements SearchRepository {
  final SearchApiService _searchApiService;
  SearchRepositoryImpl()
      : _searchApiService = ApiServiceFactory.searchApiService;

  @override
  Future<DataState<List<ProductEntity>>> searchProducts(String name) async {
    try {
      final httpResponse = await _searchApiService.searchProducts(name);
      if (httpResponse.response.statusCode == HttpStatus.ok) {
        final List<ProductEntity> searchResponse = httpResponse.data.result
            .map<ProductEntity>((e) => ProductModel.toEntity(e))
            .toList();
        return DataSuccess(searchResponse);
      } else {
        return DataFailed(DioException(
            error: httpResponse.response.statusMessage,
            response: httpResponse.response,
            type: DioExceptionType.badResponse,
            requestOptions: httpResponse.response.requestOptions));
      }
    } on DioException catch (e) {
      return DataFailed(e);
    }
  }

  @override
  Future<DataState<List<ShopEntity>>> searchShops(String name) async {
    try {
      final httpResponse = await _searchApiService.searchShops(name);
      if (httpResponse.response.statusCode == HttpStatus.ok) {
        final List<ShopEntity> searchResponse = httpResponse.data.result
            .map<ShopEntity>((e) => ShopModel.toEntity(e))
            .toList();
        return DataSuccess(searchResponse);
      } else {
        return DataFailed(DioException(
            error: httpResponse.response.statusMessage,
            response: httpResponse.response,
            type: DioExceptionType.badResponse,
            requestOptions: httpResponse.response.requestOptions));
      }
    } on DioException catch (e) {
      return DataFailed(e);
    }
  }
}
