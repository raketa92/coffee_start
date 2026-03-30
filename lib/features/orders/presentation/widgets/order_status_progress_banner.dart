import 'package:coffee_start/core/constants/constants.dart';
import 'package:coffee_start/core/utils/formatters.dart';
import 'package:coffee_start/features/orders/domain/entities/order.dart';
import 'package:flutter/material.dart';

class OrderStatusProgressBanner extends StatelessWidget {
  final OrderEntity order;
  final OrderStatuses status;

  const OrderStatusProgressBanner({
    super.key,
    required this.order,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    final progress = _progressForStatus(status);
    return Material(
      elevation: 3,
      borderRadius: BorderRadius.circular(14),
      color: Colors.white,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: Colors.black12),
        ),
        child: Row(
          children: [
            _StatusIcon(status: status),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Order #${order.orderNumber}",
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    getOrderStatus(status),
                    style: const TextStyle(
                      fontSize: 13,
                      color: Colors.black54,
                    ),
                  ),
                  const SizedBox(height: 8),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: LinearProgressIndicator(
                      minHeight: 6,
                      value: progress,
                      backgroundColor: Colors.black12,
                      valueColor:
                          const AlwaysStoppedAnimation<Color>(Colors.brown),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  double _progressForStatus(OrderStatuses status) {
    switch (status) {
      case OrderStatuses.pending:
        return 0.1;
      case OrderStatuses.waitingClientApproval:
        return 0.25;
      case OrderStatuses.inProgress:
        return 0.5;
      case OrderStatuses.onDelivery:
        return 0.8;
      case OrderStatuses.completed:
        return 1.0;
      case OrderStatuses.canceled:
      case OrderStatuses.rejected:
        return 1.0;
      default:
        return 0.0;
    }
  }
}

class _StatusIcon extends StatelessWidget {
  final OrderStatuses status;

  const _StatusIcon({required this.status});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: _colorForStatus(status).withOpacity(0.15),
        shape: BoxShape.circle,
      ),
      child: Icon(
        _iconForStatus(status),
        size: 20,
        color: _colorForStatus(status),
      ),
    );
  }

  Color _colorForStatus(OrderStatuses status) {
    switch (status) {
      case OrderStatuses.completed:
        return Colors.green;
      case OrderStatuses.canceled:
      case OrderStatuses.rejected:
        return Colors.red;
      case OrderStatuses.onDelivery:
        return Colors.orange;
      case OrderStatuses.inProgress:
        return Colors.brown;
      case OrderStatuses.waitingClientApproval:
        return Colors.blueGrey;
      case OrderStatuses.pending:
        return Colors.blue;
      default:
        return Colors.black54;
    }
  }

  IconData _iconForStatus(OrderStatuses status) {
    switch (status) {
      case OrderStatuses.completed:
        return Icons.check_circle;
      case OrderStatuses.canceled:
      case OrderStatuses.rejected:
        return Icons.cancel;
      case OrderStatuses.onDelivery:
        return Icons.delivery_dining;
      case OrderStatuses.inProgress:
        return Icons.coffee;
      case OrderStatuses.waitingClientApproval:
        return Icons.hourglass_bottom;
      case OrderStatuses.pending:
        return Icons.receipt_long;
      default:
        return Icons.info_outline;
    }
  }
}
