import 'package:coffee_start/core/api_response/api_response.dart';
import 'package:coffee_start/features/products/data/models/product.dart';
import 'package:coffee_start/features/shops/data/models/shop.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

part 'search_api_service.g.dart';

@RestApi()
abstract class SearchApiService {
  factory SearchApiService(Dio dio) = _SearchApiService;

  @GET('/search/product')
  Future<HttpResponse<ApiResponseList<ProductModel>>> searchProducts(
      @Query("name") String name);
  @GET('/shop/product')
  Future<HttpResponse<ApiResponseList<ShopModel>>> searchShops(
      @Query("name") String name);
}
