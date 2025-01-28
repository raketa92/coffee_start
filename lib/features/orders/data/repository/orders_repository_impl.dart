import 'dart:io';

import 'package:coffee_start/core/api_response/api_response.dart';
import 'package:coffee_start/core/api_service/api_service.dart';
import 'package:coffee_start/core/resources/data_state.dart';
import 'package:coffee_start/features/orders/data/datasource/dto/check_order_dto.dart';
import 'package:coffee_start/features/orders/data/datasource/dto/create_order_dto.dart';
import 'package:coffee_start/features/orders/data/datasource/orders_api_service.dart';
import 'package:coffee_start/features/orders/data/models/orders.dart';
import 'package:coffee_start/features/orders/domain/entities/order.dart';
import 'package:coffee_start/features/orders/domain/repository/order_repository.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

class OrderRepositoryImpl implements OrderRepository {
  final OrdersApiService _ordersApiService;
  // final MockOrdersApiService _ordersApiService;
  OrderRepositoryImpl()
      : _ordersApiService = ApiServiceFactory.ordersApiService;

  @override
  Future<DataState<List<OrderEntity>>> getOrders(
      {List<String>? orderGuids}) async {
    try {
      HttpResponse<ApiResponseList<OrderModel>> httpResponse;

      if (orderGuids != null && orderGuids.isNotEmpty) {
        httpResponse = await _ordersApiService.getOrdersByGuid(
            orderGuids: orderGuids.join(','));
      } else {
        httpResponse = await _ordersApiService.getOrders();
      }

      if (httpResponse.response.statusCode == HttpStatus.ok) {
        return DataSuccess(httpResponse.data.result);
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
  Future<DataState<CreateOrderResponseDto>> createOrder(
      CreateOrderDto createOrderDto) async {
    try {
      final httpResponse = await _ordersApiService.createOrder(createOrderDto);
      if (httpResponse.response.statusCode == HttpStatus.created) {
        return DataSuccess(httpResponse.data.result);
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
  Future<DataState<OrderEntity>> getOrder(String orderNumber) async {
    try {
      final httpResponse = await _ordersApiService.getOrder(orderNumber);
      if (httpResponse.response.statusCode == HttpStatus.ok) {
        return DataSuccess(httpResponse.data.result[0]);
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
  Future<DataState<CheckOrderResponseDto>> checkOrderStatus(
      String orderGuid) async {
    try {
      final httpResponse = await _ordersApiService.checkOrderStatus(orderGuid);
      if (httpResponse.response.statusCode == HttpStatus.ok) {
        return DataSuccess(httpResponse.data.result);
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
