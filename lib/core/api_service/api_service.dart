import 'package:coffee_start/core/api_service/network_interceptors.dart';
import 'package:coffee_start/core/constants/constants.dart';
import 'package:coffee_start/features/auth/data/datasource/auth_api_service.dart';
import 'package:coffee_start/features/banner/data/datasource/remote/banner_api_service.dart';
import 'package:coffee_start/features/categories/data/datasources/remote/categories_api_service.dart';
import 'package:coffee_start/features/orders/data/datasource/orders_api_service.dart';
import 'package:coffee_start/features/products/data/datasource/remote/products_api_service.dart';
import 'package:coffee_start/features/search/data/datasource/remote/search_api_service.dart';
import 'package:coffee_start/features/shops/data/datasource/shops_api_service.dart';
import 'package:coffee_start/features/user/data/datasource/remote/user_api_service.dart';
import 'package:dio/dio.dart';

class ApiServiceFactory {
  static final Dio _dio = Dio()
    ..options.baseUrl = apiBaseUrl
    ..interceptors.add(NetworkInterceptors());
  // ..interceptors.add(LogInterceptor(responseBody: true));

  static final CategoriesApiService categoriesApiService =
      CategoriesApiService(_dio);

  static final ProductsApiService productsApiService = ProductsApiService(_dio);
  static final ShopsApiService shopApiService = ShopsApiService(_dio);
  static final OrdersApiService ordersApiService = OrdersApiService(_dio);
  static final AuthApiService authApiService = AuthApiService(_dio);
  static final BannerApiService bannerApiService = BannerApiService(_dio);
  static final UserApiService userApiService = UserApiService(_dio);
  static final SearchApiService searchApiService = SearchApiService(_dio);
}
