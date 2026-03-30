import 'package:coffee_start/config/app_config.dart';

const String apiBaseUrl = AppConfig.baseUrl;
const String productImageUrl = '$apiBaseUrl/images/product';
const String categoryImageUrl = '$apiBaseUrl/images/category';
const String shopImageUrl = '$apiBaseUrl/images/shop';

class PaymentMethods {
  static const String card = 'card';
  static const String cash = 'cash';
}

enum OrderStatuses {
  pending,
  waitingClientApproval,
  inProgress,
  onDelivery,
  completed,
  canceled,
  rejected,
  unknownStatus,
}

const List<String> deliveryTimeOptions = [
  '07:00-09:00',
  '09:00-11:00',
  '11:00-14:00',
  '14:00-16:00',
  '16:00-20:00',
];

enum OrdersFilterTab { inProgress, completed, cancelled }