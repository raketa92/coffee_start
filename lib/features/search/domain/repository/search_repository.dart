import 'package:coffee_start/core/resources/data_state.dart';
import 'package:coffee_start/features/products/domain/entities/product.dart';
import 'package:coffee_start/features/shops/domain/entities/shop.dart';

abstract class SearchRepository {
  Future<DataState<List<ProductEntity>>> searchProducts(String name);
  Future<DataState<List<ShopEntity>>> searchShops(String name);
}
