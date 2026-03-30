import 'package:coffee_start/features/auth/data/datasource/auth_api_service.dart';
import 'package:coffee_start/features/auth/data/repository/auth_repository_impl.dart';
import 'package:coffee_start/features/auth/domain/repository/auth_repository.dart';
import 'package:coffee_start/features/auth/domain/usecases/logout.dart';
import 'package:coffee_start/features/auth/domain/usecases/refresh_token.dart';
import 'package:coffee_start/features/auth/domain/usecases/request_otp.dart';
import 'package:coffee_start/features/auth/domain/usecases/save_tokens.dart';
import 'package:coffee_start/features/auth/domain/usecases/sign_in.dart';
import 'package:coffee_start/features/auth/domain/usecases/sign_up.dart';
import 'package:coffee_start/features/auth/domain/usecases/verify_change_email_otp.dart';
import 'package:coffee_start/features/auth/domain/usecases/verify_change_password_otp.dart';
import 'package:coffee_start/features/auth/domain/usecases/verify_change_phone_otp.dart';
import 'package:coffee_start/features/auth/domain/usecases/verify_otp.dart';
import 'package:coffee_start/features/auth/presentation/bloc/remote/auth/auth_bloc.dart';
import 'package:coffee_start/features/banner/data/datasource/remote/banner_api_service.dart';
import 'package:coffee_start/features/banner/data/repository/banner_repository_impl.dart';
import 'package:coffee_start/features/banner/domain/repository/banner_repository.dart';
import 'package:coffee_start/features/banner/domain/usecases/get_banners.dart';
import 'package:coffee_start/features/banner/presentation/bloc/remote/banner_bloc.dart';
import 'package:coffee_start/features/card/data/repository/card_repository_local_impl.dart';
import 'package:coffee_start/features/card/domain/repository/card_repository_local.dart';
import 'package:coffee_start/features/card/domain/usecases/add_card.dart';
import 'package:coffee_start/features/card/domain/usecases/get_cards.dart';
import 'package:coffee_start/features/card/domain/usecases/remove_card.dart';
import 'package:coffee_start/features/card/domain/usecases/update_card.dart';
import 'package:coffee_start/features/card/presentation/bloc/local/card/card_local_bloc.dart';
import 'package:coffee_start/features/cart/data/repository/cart_item_repository_local_impl.dart';
import 'package:coffee_start/features/cart/domain/repository/cart_repository_local.dart';
import 'package:coffee_start/features/cart/domain/usecases/add_to_cart.dart';
import 'package:coffee_start/features/cart/domain/usecases/get_cart_items.dart';
import 'package:coffee_start/features/cart/domain/usecases/remove_from_cart.dart';
import 'package:coffee_start/features/cart/domain/usecases/save_cart_items.dart';
import 'package:coffee_start/features/cart/presentation/bloc/local/cart_items/cart_items_local_bloc.dart';
import 'package:coffee_start/features/categories/data/datasources/remote/categories_api_service.dart';
import 'package:coffee_start/features/categories/data/repository/category_repository_impl.dart';
import 'package:coffee_start/features/categories/domain/repository/category_repository.dart';
import 'package:coffee_start/features/categories/domain/usecases/get_categories.dart';
import 'package:coffee_start/features/categories/presentation/remote/bloc/remote_category_bloc.dart';
import 'package:coffee_start/features/orders/data/datasource/orders_api_service.dart';
import 'package:coffee_start/features/orders/data/datasource/order_status_socket_client.dart';
import 'package:coffee_start/features/orders/data/repository/orders_repository_impl.dart';
import 'package:coffee_start/features/orders/data/repository/order_status_live_repository_impl.dart';
import 'package:coffee_start/features/orders/domain/repository/order_repository.dart';
import 'package:coffee_start/features/orders/domain/repository/order_status_live_repository.dart';
import 'package:coffee_start/features/orders/domain/usecases/check_order_status.dart';
import 'package:coffee_start/features/orders/domain/usecases/create_order.dart';
import 'package:coffee_start/features/orders/domain/usecases/get_order.dart';
import 'package:coffee_start/features/orders/domain/usecases/get_orders.dart';
import 'package:coffee_start/features/orders/presentation/bloc/live_order_status/order_status_live_bloc.dart';
import 'package:coffee_start/features/orders/presentation/bloc/local/checkout/local_checkout_bloc.dart';
import 'package:coffee_start/features/orders/presentation/bloc/remote/orders/remote_orders_bloc.dart';
import 'package:coffee_start/features/products/data/datasource/remote/products_api_service.dart';
import 'package:coffee_start/features/products/data/repository/product_repository_impl.dart';
import 'package:coffee_start/features/products/data/repository/product_repository_local_impl.dart';
import 'package:coffee_start/features/products/domain/repository/product_repository.dart';
import 'package:coffee_start/features/products/domain/repository/product_repository_local.dart';
import 'package:coffee_start/features/products/domain/usecases/add_liked_product.dart';
import 'package:coffee_start/features/products/domain/usecases/get_liked_products.dart';
import 'package:coffee_start/features/products/domain/usecases/get_new_products.dart';
import 'package:coffee_start/features/products/domain/usecases/get_popular_products.dart';
import 'package:coffee_start/features/products/domain/usecases/get_product.dart';
import 'package:coffee_start/features/products/domain/usecases/get_products.dart';
import 'package:coffee_start/features/products/domain/usecases/get_products_by_category.dart';
import 'package:coffee_start/features/products/domain/usecases/get_products_by_shop.dart';
import 'package:coffee_start/features/products/domain/usecases/remove_liked_product.dart';
import 'package:coffee_start/features/products/presentation/bloc/local/liked_products/liked_products_local_bloc.dart';
import 'package:coffee_start/features/products/presentation/bloc/remote/new_products/remote_new_products_bloc.dart';
import 'package:coffee_start/features/products/presentation/bloc/remote/popular_products/remote_popular_products_bloc.dart';
import 'package:coffee_start/features/products/presentation/bloc/remote/product_details/remote_product_details_bloc.dart';
import 'package:coffee_start/features/products/presentation/bloc/remote/products_by_category/remote_products_by_category_bloc.dart';
import 'package:coffee_start/features/products/presentation/bloc/remote/products_by_shop/remote_products_by_shop_bloc.dart';
import 'package:coffee_start/features/products/presentation/bloc/remote/remote_product_bloc.dart';
import 'package:coffee_start/features/search/data/datasource/remote/search_api_service.dart';
import 'package:coffee_start/features/search/data/repository/search_repository_impl.dart';
import 'package:coffee_start/features/search/domain/repository/search_repository.dart';
import 'package:coffee_start/features/search/domain/usecases/search_products.dart';
import 'package:coffee_start/features/search/domain/usecases/search_shops.dart';
import 'package:coffee_start/features/search/presentation/bloc/remote/search_bloc.dart';
import 'package:coffee_start/features/shops/data/datasource/shops_api_service.dart';
import 'package:coffee_start/features/shops/data/repository/shop_repository_impl.dart';
import 'package:coffee_start/features/shops/domain/repository/shop_repository.dart';
import 'package:coffee_start/features/shops/domain/usecases/get_shop_details.dart';
import 'package:coffee_start/features/shops/domain/usecases/get_shops.dart';
import 'package:coffee_start/features/shops/presentation/bloc/remote/shop_details/remote_shop_details_bloc.dart';
import 'package:coffee_start/features/shops/presentation/bloc/remote/shops/remote_shops_bloc.dart';
import 'package:coffee_start/features/user/data/datasource/remote/user_api_service.dart';
import 'package:coffee_start/features/user/data/repository/user_repository_impl.dart';
import 'package:coffee_start/features/user/domain/repository/user_repository.dart';
import 'package:coffee_start/features/user/domain/usecases/update_email.dart';
import 'package:coffee_start/features/user/domain/usecases/update_password.dart';
import 'package:coffee_start/features/user/domain/usecases/update_phone.dart';
import 'package:coffee_start/features/user/domain/usecases/update_profile.dart';
import 'package:coffee_start/features/user/presentation/bloc/remote/user/user_bloc.dart';
import 'package:coffee_start/core/constants/constants.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:path_provider/path_provider.dart';

final sl = GetIt.instance;

Future<void> initializeDependencies() async {
  final storage = HydratedBloc.storage = await HydratedStorage.build(
    storageDirectory: await getApplicationDocumentsDirectory(),
  );

  sl.registerSingleton<Dio>(Dio());

  sl.registerSingleton<CategoriesApiService>(CategoriesApiService(sl()));
  sl.registerSingleton<ProductsApiService>(ProductsApiService(sl()));
  sl.registerSingleton<ShopsApiService>(ShopsApiService(sl()));
  sl.registerSingleton<OrdersApiService>(OrdersApiService(sl()));
  sl.registerSingleton<AuthApiService>(AuthApiService(sl()));
  sl.registerSingleton<BannerApiService>(BannerApiService(sl()));
  sl.registerSingleton<UserApiService>(UserApiService(sl()));
  sl.registerSingleton<SearchApiService>(SearchApiService(sl()));

  sl.registerSingleton<ProductRepository>(ProductRepositoryImpl());
  sl.registerSingleton<CategoryRepository>(CategoryRepositoryImpl());
  sl.registerSingleton<ShopRepository>(ShopRepositoryImpl());
  sl.registerSingleton<ProductRepositoryLocal>(
      ProductRepositoryLocalImpl(storage: storage));
  sl.registerSingleton<CartItemRepositoryLocal>(
      CartItemRepositoryLocalImpl(storage: storage));
  sl.registerSingleton<CardRepositoryLocal>(
      CardRepositoryLocalImpl(storage: storage));
  sl.registerSingleton<OrderRepository>(OrderRepositoryImpl());
  sl.registerSingleton<AuthRepository>(AuthRepositoryImpl());
  sl.registerSingleton<OrderStatusSocketClient>(
    OrderStatusSocketClient(authRepository: sl<AuthRepository>(), baseUrl: apiBaseUrl),
  );
  sl.registerSingleton<OrderStatusLiveRepository>(
    OrderStatusLiveRepositoryImpl(sl<OrderStatusSocketClient>()),
  );
  sl.registerSingleton<BannerRepository>(BannerRepositoryImpl());
  sl.registerSingleton<UserRepository>(UserRepositoryImpl());
  sl.registerSingleton<SearchRepository>(SearchRepositoryImpl());

  sl.registerFactory<RemoteCategoryBloc>(() => RemoteCategoryBloc(sl()));
  sl.registerFactory<RemoteProductBloc>(() => RemoteProductBloc(sl()));
  sl.registerFactory<RemotePopularProductsBloc>(
      () => RemotePopularProductsBloc(sl()));
  sl.registerFactory<RemoteNewProductsBloc>(() => RemoteNewProductsBloc(sl()));
  sl.registerFactory<RemoteProductsByCategoryBloc>(
      () => RemoteProductsByCategoryBloc(sl()));
  sl.registerFactory<RemoteProductsByShopBloc>(
      () => RemoteProductsByShopBloc(sl()));
  sl.registerFactory<RemoteProductDetailsBloc>(
      () => RemoteProductDetailsBloc(sl()));
  sl.registerFactory<RemoteShopsBloc>(() => RemoteShopsBloc(sl()));
  sl.registerFactory<RemoteShopDetailsBloc>(() => RemoteShopDetailsBloc(sl()));
  sl.registerFactory<LikedProductsLocalBloc>(
      () => LikedProductsLocalBloc(sl(), sl(), sl()));
  sl.registerFactory<CartItemsLocalBloc>(
      () => CartItemsLocalBloc(storage, sl(), sl(), sl(), sl()));
  sl.registerFactory<CardLocalBloc>(
      () => CardLocalBloc(sl(), sl(), sl(), sl()));
  sl.registerFactory<RemoteOrdersBloc>(
      () => RemoteOrdersBloc(storage, sl(), sl(), sl(), sl()));
  sl.registerFactory<OrderStatusLiveBloc>(() => OrderStatusLiveBloc(sl()));
  sl.registerFactory<LocalCheckoutBloc>(() => LocalCheckoutBloc(storage));
  sl.registerFactory<AuthBloc>(() => AuthBloc(
        sl(),
        sl(),
        sl(),
        sl(),
        sl(),
        sl(),
        sl(),
        sl(),
        sl(),
        sl(),
      ));
  sl.registerFactory<BannerBloc>(() => BannerBloc(sl()));
  sl.registerFactory<UserBloc>(() => UserBloc(sl(), sl(), sl(), sl()));
  sl.registerFactory<SearchBloc>(() => SearchBloc(sl(), sl()));

  sl.registerSingleton<GetCategoriesUseCase>(GetCategoriesUseCase(sl()));
  sl.registerSingleton<GetProductsUseCase>(GetProductsUseCase(sl()));
  sl.registerSingleton<GetNewProductsUseCase>(GetNewProductsUseCase(sl()));
  sl.registerSingleton<GetPopularProductsUseCase>(
      GetPopularProductsUseCase(sl()));
  sl.registerSingleton<GetProductsByCategoryUseCase>(
      GetProductsByCategoryUseCase(sl()));
  sl.registerSingleton<GetProductsByShopUseCase>(
      GetProductsByShopUseCase(sl()));
  sl.registerSingleton<GetProductUseCase>(GetProductUseCase(sl()));
  sl.registerSingleton<GetShopsUseCase>(GetShopsUseCase(sl()));
  sl.registerSingleton<GetShopDetailsUseCase>(GetShopDetailsUseCase(sl()));
  sl.registerSingleton<AddLikedProductUseCase>(AddLikedProductUseCase(sl()));
  sl.registerSingleton<GetLikedProductsUseCase>(GetLikedProductsUseCase(sl()));
  sl.registerSingleton<RemoveLikedProductUseCase>(
      RemoveLikedProductUseCase(sl()));
  sl.registerSingleton<AddToCartUseCase>(AddToCartUseCase(sl()));
  sl.registerSingleton<GetCartItemsUseCase>(GetCartItemsUseCase(sl()));
  sl.registerSingleton<RemoveFromCartUseCase>(RemoveFromCartUseCase(sl()));
  sl.registerSingleton<SaveCartItemsUseCase>(SaveCartItemsUseCase(sl()));
  sl.registerSingleton<AddCardUseCase>(AddCardUseCase(sl()));
  sl.registerSingleton<UpdateCardUseCase>(UpdateCardUseCase(sl()));
  sl.registerSingleton<RemoveCardUseCase>(RemoveCardUseCase(sl()));
  sl.registerSingleton<GetCardsUseCase>(GetCardsUseCase(sl()));
  sl.registerSingleton<GetOrdersUseCase>(GetOrdersUseCase(sl()));
  sl.registerSingleton<GetOrderUseCase>(GetOrderUseCase(sl()));
  sl.registerSingleton<CheckOrderStatusUseCase>(CheckOrderStatusUseCase(sl()));
  sl.registerSingleton<CreateOrdersUseCase>(CreateOrdersUseCase(sl()));
  sl.registerSingleton<LogoutUseCase>(LogoutUseCase(sl()));
  sl.registerSingleton<RefreshTokenUseCase>(RefreshTokenUseCase(sl()));
  sl.registerSingleton<SaveTokensUseCase>(SaveTokensUseCase(sl()));
  sl.registerSingleton<SignInUseCase>(SignInUseCase(sl()));
  sl.registerSingleton<SignUpUseCase>(SignUpUseCase(sl()));
  sl.registerSingleton<GetBannersUseCase>(GetBannersUseCase(sl()));
  sl.registerSingleton<UpdateProfileUseCase>(UpdateProfileUseCase(sl()));
  sl.registerSingleton<UpdatePhoneUseCase>(UpdatePhoneUseCase(sl()));
  sl.registerSingleton<UpdatePasswordUseCase>(UpdatePasswordUseCase(sl()));
  sl.registerSingleton<UpdateEmailUseCase>(UpdateEmailUseCase(sl()));
  sl.registerSingleton<SearchProductsUseCase>(SearchProductsUseCase(sl()));
  sl.registerSingleton<SearchShopsUseCase>(SearchShopsUseCase(sl()));
  sl.registerSingleton<VerifyOtpUseCase>(VerifyOtpUseCase(sl()));
  sl.registerSingleton<VerifyChangePhoneOtpUseCase>(
      VerifyChangePhoneOtpUseCase(sl()));
  sl.registerSingleton<VerifyChangePasswordOtpUseCase>(
      VerifyChangePasswordOtpUseCase(sl()));
  sl.registerSingleton<VerifyChangeEmailOtpUseCase>(
      VerifyChangeEmailOtpUseCase(sl()));
  sl.registerSingleton<RequestOtpUseCase>(RequestOtpUseCase(sl()));
}
