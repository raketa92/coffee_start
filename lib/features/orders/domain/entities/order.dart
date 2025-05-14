import 'package:coffee_start/core/constants/constants.dart';
import 'package:coffee_start/features/cart/domain/entities/cart_item.dart';
import 'package:equatable/equatable.dart';

class OrderEntity extends Equatable {
  final String guid;
  final String? orderNumber;
  final String shopName;
  final double rating;
  final double totalPrice;
  final List<CartItemProductEntity> products;
  final OrderStatuses status;
  final DateTime date;
  final String deliveryTime;

  const OrderEntity(
      {required this.guid,
      this.orderNumber,
      required this.shopName,
      required this.totalPrice,
      required this.rating,
      required this.products,
      required this.status,
      required this.date,
      required this.deliveryTime});

  @override
  List<Object?> get props => [guid, shopName, totalPrice, rating, status];

  factory OrderEntity.fromJson(Map<String, dynamic> json) {
    var productsFromJson = json['products'] as List;
    List<CartItemProductEntity> products = productsFromJson
        .map((product) => CartItemProductEntity.fromJson(product))
        .toList();
    return OrderEntity(
        guid: json['guid'],
        totalPrice: json['totalPrice'] is String
            ? double.parse(json['totalPrice'])
            : json['totalPrice'].toDouble(),
        shopName: json['name'],
        rating: json['rating'],
        products: products,
        status: OrderStatuses.values
            .firstWhere((e) => e.toString().split('.').last == json['status']),
        date: json['date'],
        deliveryTime: json['deliveryTime'] ?? '00:00');
  }
}
