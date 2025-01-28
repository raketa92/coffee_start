import 'dart:async';
import 'dart:convert';

import 'package:bloc/bloc.dart';
import 'package:coffee_start/core/constants/constants.dart';
import 'package:coffee_start/core/constants/storage_keys.dart';
import 'package:coffee_start/core/resources/data_state.dart';
import 'package:coffee_start/core/utils/formatters.dart';
import 'package:coffee_start/features/orders/data/datasource/dto/create_order_dto.dart';
import 'package:coffee_start/features/orders/domain/entities/checkout.dart';
import 'package:coffee_start/features/orders/domain/entities/order.dart';
import 'package:coffee_start/features/orders/domain/usecases/check_order_status.dart';
import 'package:coffee_start/features/orders/domain/usecases/create_order.dart';
import 'package:coffee_start/features/orders/domain/usecases/get_order.dart';
import 'package:coffee_start/features/orders/domain/usecases/get_orders.dart';
import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';

part 'remote_orders_event.dart';
part 'remote_orders_state.dart';

class RemoteOrdersBloc extends Bloc<RemoteOrdersEvent, RemoteOrdersState>
    with HydratedMixin {
  final HydratedStorage storage;
  final GetOrdersUseCase _getOrdersUseCase;
  final GetOrderUseCase _getOrderUseCase;
  final CheckOrderStatusUseCase _checkOrderStatusUseCase;
  final CreateOrdersUseCase _createOrdersUseCase;
  RemoteOrdersBloc(this.storage, this._getOrdersUseCase, this._getOrderUseCase,
      this._checkOrderStatusUseCase, this._createOrdersUseCase)
      : super(RemoteOrdersInitial()) {
    on<GetOrders>(onGetOrders);
    on<GetOrder>(onGetOrder);
    on<CheckOrderStatus>(onCheckOrderStatus);
    on<CreateOrder>(onCreateOrder);
  }

  FutureOr<void> onGetOrders(
      GetOrders event, Emitter<RemoteOrdersState> emit) async {
    emit(RemoteOrdersLoading());
    final isRegistered = await isUserRegistered();
    if (isRegistered) {
      final dataState = await _getOrdersUseCase();
      if (dataState is DataSuccess) {
        emit(RemoteOrdersLoaded(dataState.data!));
      } else if (dataState is DataFailed) {
        emit(RemoteOrdersError(dataState.error!));
      } else {
        emit(RemoteOrdersError(DioException(
            error: "onGetOrders Unhandled case",
            requestOptions: RequestOptions(path: 'order'))));
      }
    } else {
      final orderGuids = await _getExistingOrderGuids();

      if (orderGuids.isNotEmpty) {
        final dataState = await _getOrdersUseCase(params: orderGuids);

        if (dataState is DataSuccess) {
          emit(RemoteOrdersLoaded(dataState.data!));
        } else if (dataState is DataFailed) {
          emit(RemoteOrdersError(dataState.error!));
        } else {
          emit(RemoteOrdersError(DioException(
              error: "onGetOrders Unhandled case",
              requestOptions: RequestOptions(path: 'order'))));
        }
      } else {
        emit(RemoteOrdersError(DioException(
            error: "No orders found in local storage",
            requestOptions: RequestOptions(path: 'order'))));
      }
    }
  }

  FutureOr<void> onCreateOrder(
      CreateOrder event, Emitter<RemoteOrdersState> emit) async {
    emit(RemoteOrdersLoading());
    final orderItems = event.checkoutData.orderItemsInfo.orderItems
        .map((item) => CartProductDto(
            quantity: item.quantity, productGuid: item.product.guid))
        .toList();
    final payload = CreateOrderDto(
        shopGuid: event.checkoutData.shopGuid,
        phone: event.checkoutData.contactInfo.phone,
        address: event.checkoutData.contactInfo.address,
        paymentMethod: event.checkoutData.paymentInfo.paymentMethod,
        totalPrice: event.checkoutData.orderItemsInfo.totalPrice,
        orderItems: orderItems);

    final dataState = await _createOrdersUseCase(params: payload);

    if (dataState is DataSuccess) {
      if (await isUserRegistered() == false) {
        List<String> existingOrderGuids = await _getExistingOrderGuids();
        existingOrderGuids.add(dataState.data!.guid);

        await _saveData(existingOrderGuids);
      }
      if (payload.paymentMethod == PaymentMethods.card) {
        emit(CardPaymentOrderCreated(dataState.data!.formUrl!));
      } else {
        emit(OrderCreated(dataState.data!.orderNumber));
      }
    } else if (dataState is DataFailed) {
      print('createOrder DataFailed:');
      print(dataState.error?.response);
      emit(RemoteOrdersError(dataState.error!));
    } else {
      emit(RemoteOrdersError(DioException(
          error: "onCreateOrder Unhandled case",
          requestOptions: RequestOptions(path: 'order'))));
    }
  }

  FutureOr<void> onGetOrder(
      GetOrder event, Emitter<RemoteOrdersState> emit) async {
    emit(RemoteOrderLoading());
    final dataState = await _getOrderUseCase(params: event.orderNumber);
    if (dataState is DataSuccess) {
      emit(RemoteOrderLoaded(dataState.data!));
    } else if (dataState is DataFailed) {
      emit(RemoteOrderError(dataState.error!));
    } else {
      emit(RemoteOrderError(DioException(
          error: "onGetOrders Unhandled case",
          requestOptions: RequestOptions(path: 'order'))));
    }
  }

  FutureOr<void> onCheckOrderStatus(
      CheckOrderStatus event, Emitter<RemoteOrdersState> emit) async {
    emit(RemoteOrderStatusCheckLoading());
    final dataState = await _checkOrderStatusUseCase(params: event.orderGuid);
    if (dataState is DataSuccess) {
      emit(RemoteOrderStatusCheckCompleted(
          stringToOrderStatus(dataState.data!.status)));
    } else if (dataState is DataFailed) {
      emit(RemoteOrderStatusCheckError(dataState.error!));
    } else {
      emit(RemoteOrderStatusCheckError(DioException(
          error: "onGetOrders Unhandled case",
          requestOptions: RequestOptions(path: 'order/status/:orderNumber'))));
    }
  }

  Future<void> _saveData(List<String> orderGuids) async {
    try {
      final jsonString = jsonEncode(orderGuids);
      const key = userOrderGuidsKey;
      await storage.write(key, jsonString);
    } catch (e) {
      print("Error saving orderGuids to storage: $e");
    }
  }

  Future<void> _removeData() async {
    try {
      const key = userOrderGuidsKey;
      await storage.delete(key);
    } catch (e) {
      print("Error removing orderGuids from storage: $e");
    }
  }

  Future<List<String>> _getExistingOrderGuids() async {
    const key = userOrderGuidsKey;
    final jsonString = await storage.read(key);
    if (jsonString != null) {
      final List<dynamic> jsonList = jsonDecode(jsonString);
      return jsonList.cast<String>();
    }
    return [];
  }

  @override
  RemoteOrdersState? fromJson(Map<String, dynamic> json) {
    try {
      if (json[userOrderGuidsKey] is List) {
        List<String> orderGuids = List<String>.from(json[userOrderGuidsKey]);
        return RemoteOrderGuidsLoaded(orderGuids);
      }
    } catch (e) {
      print("Error RemoteOrderState fromJson: $e");
    }
    return null;
  }

  @override
  Map<String, dynamic>? toJson(RemoteOrdersState state) {
    if (state is RemoteOrderGuidsLoaded) {
      return {userOrderGuidsKey: state.orderGuids};
    }
    return null;
  }

  Future<bool> isUserRegistered() async {
    const key = userRegisteredKey;
    final jsonString = await storage.read(key);
    if (jsonString != null) {
      return jsonString == 'true';
    }
    return false;
  }
}
