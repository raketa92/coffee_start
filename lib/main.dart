import 'package:coffee_start/config/routes/app_routes.dart';
import 'package:coffee_start/config/theme/app_theme.dart';
import 'package:coffee_start/core/constants/routes.dart';
import 'package:coffee_start/core/constants/storage_keys.dart';
import 'package:coffee_start/features/auth/presentation/bloc/remote/auth/auth_bloc.dart';
import 'package:coffee_start/features/banner/presentation/bloc/remote/banner_bloc.dart';
import 'package:coffee_start/features/card/presentation/bloc/local/card/card_local_bloc.dart';
import 'package:coffee_start/features/cart/presentation/bloc/local/cart_items/cart_items_local_bloc.dart';
import 'package:coffee_start/features/categories/presentation/remote/bloc/remote_category_bloc.dart';
import 'package:coffee_start/features/orders/presentation/bloc/remote/orders/remote_orders_bloc.dart';
import 'package:coffee_start/features/orders/presentation/bloc/live_order_status/order_status_live_bloc.dart';
import 'package:coffee_start/features/products/presentation/bloc/local/liked_products/liked_products_local_bloc.dart';
import 'package:coffee_start/features/products/presentation/bloc/remote/new_products/remote_new_products_bloc.dart';
import 'package:coffee_start/features/products/presentation/bloc/remote/popular_products/remote_popular_products_bloc.dart';
import 'package:coffee_start/features/user/presentation/bloc/remote/user/user_bloc.dart';
import 'package:coffee_start/injection_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDependencies();

  final prefs = await SharedPreferences.getInstance();
  final bool isFirstTime = true;
  // final bool isFirstTime = prefs.getBool(firstTimeKey) ?? true;
  final bool isGuest = prefs.getBool(isGuestKey) ?? false;
  final bool isLoggedIn = prefs.getBool(loggedInKey) ?? false;

  runApp(MainApp(
    isFirstTime: isFirstTime,
    isLoggedIn: isLoggedIn,
    isGuest: isGuest,
  ));
}

class MainApp extends StatelessWidget {
  final bool isFirstTime;
  final bool isGuest;
  final bool isLoggedIn;
  const MainApp(
      {super.key,
      required this.isFirstTime,
      required this.isLoggedIn,
      required this.isGuest});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<RemoteCategoryBloc>(
          create: (context) =>
              sl<RemoteCategoryBloc>()..add(const GetCategories()),
        ),
        BlocProvider<RemoteNewProductsBloc>(
          create: (context) =>
              sl<RemoteNewProductsBloc>()..add(const GetNewProducts()),
        ),
        BlocProvider<RemotePopularProductsBloc>(
          create: (context) =>
              sl<RemotePopularProductsBloc>()..add(const GetPopularProducts()),
        ),
        BlocProvider<LikedProductsLocalBloc>(
          create: (context) =>
              sl<LikedProductsLocalBloc>()..add(const FetchLikedProducts()),
        ),
        BlocProvider<CartItemsLocalBloc>(
          create: (context) =>
              sl<CartItemsLocalBloc>()..add(const GetCartItems()),
        ),
        BlocProvider<CardLocalBloc>(
          create: (context) => sl<CardLocalBloc>()..add(const GetCards()),
        ),
        BlocProvider<RemoteOrdersBloc>(
          create: (context) => sl<RemoteOrdersBloc>(),
        ),
        BlocProvider<OrderStatusLiveBloc>(
          create: (context) =>
              sl<OrderStatusLiveBloc>()..add(const OrderStatusLiveConnect()),
        ),
        BlocProvider<AuthBloc>(
          create: (context) => sl<AuthBloc>(),
        ),
        BlocProvider<UserBloc>(
          create: (context) => sl<UserBloc>(),
        ),
        BlocProvider<BannerBloc>(
          create: (context) =>
              sl<BannerBloc>()..add(const BannerEvent.getBanners()),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: theme(),
        initialRoute: _getInitialRoute(),
        onGenerateRoute: AppRoutes.onGenerateRoutes,
      ),
    );
  }

  String _getInitialRoute() {
    if (isLoggedIn || isGuest) {
      return homeRoute;
    } else if (isFirstTime) {
      return onboardingRoute;
    } else {
      return signInRoute;
    }
  }
}
