import 'package:coffee_start/core/constants/constants.dart';
import 'package:coffee_start/features/cart/domain/entities/cart_item.dart';
import 'package:coffee_start/features/orders/domain/entities/order.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class GrabStyleOrderCard extends StatelessWidget {
  final OrderEntity order;
  final OrderStatuses status;
  final VoidCallback? onTap;

  const GrabStyleOrderCard({
    super.key,
    required this.order,
    required this.status,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final ui = OrderStatusUi.fromStatus(status);
    final dt = order.date.toLocal();

    final timestamp = _formatDateTime(dt);
    final delivery = _formatDeliveryTime(order.deliveryTime);
    final itemsLine = _itemsPreview(order.products);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6), // ✅ narrower + separation
      child: Material(
        color: const Color.fromARGB(255, 247, 238, 245),
        borderRadius: BorderRadius.circular(14),
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: onTap,
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: Colors.black12),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10), // ✅ compact padding
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// HEADER: Order # + Status
                Row(
                  children: [
                    Text(
                      'Order #${order.orderNumber ?? "-"}',
                      style: const TextStyle(
                        fontSize: 16, // ✅ smaller
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.1,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        ui.headerLabel,
                        style: TextStyle(
                          fontSize: 14, // ✅ smaller
                          fontWeight: FontWeight.w800,
                          color: ui.color,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 6),

                /// SHOP + TOTAL
                Row(
                  children: [
                    CircleAvatar(
                      radius: 14, // ✅ smaller
                      backgroundColor: const Color(0xFFF3F4F6),
                      child: Icon(
                        ui.leadingIcon,
                        size: 16, // ✅ smaller
                        color: const Color(0xFF374151),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        order.shopName,
                        style: const TextStyle(
                          fontSize: 14, // ✅ smaller
                          fontWeight: FontWeight.w800,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Text(
                      '${order.totalPrice.toStringAsFixed(2)} TMT',
                      style: const TextStyle(
                        fontSize: 13, // ✅ smaller
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),

                /// ITEMS (1–2 + N more)
                if (itemsLine.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Text(
                    itemsLine,
                    style: const TextStyle(
                      fontSize: 12, // ✅ smaller
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF6B7280),
                    ),
                    maxLines: 1, // ✅ less height
                    overflow: TextOverflow.ellipsis,
                  ),
                ],

                const SizedBox(height: 6),

                /// DELIVERY TIME
                Row(
                  children: [
                    const Icon(Icons.schedule, size: 14, color: Color(0xFF6B7280)),
                    const SizedBox(width: 5),
                    Text(
                      'Delivery: $delivery',
                      style: const TextStyle(
                        fontSize: 12, // ✅ smaller
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF374151),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 8),

                /// ICON STEPS + PROGRESS
                _OrderStepsRow(
                  steps: ui.steps,
                  activeIndex: ui.activeIndex,
                  activeColor: ui.color,
                ),

                const SizedBox(height: 6),

                /// TIMESTAMP
                Align(
                  alignment: Alignment.centerRight,
                  child: _TimestampChip(text: timestamp),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _formatDateTime(DateTime dt) {
    // 16.02.2026 • 11:01 AM
    return DateFormat('dd.MM.yyyy • hh:mm a').format(dt);
  }

  String _formatDeliveryTime(String raw) {
    if (raw.trim().isEmpty || raw == '00:00') return '—';
    return raw;
  }

  String _itemsPreview(List<CartItemProductEntity> products) {
    if (products.isEmpty) return '';

    String nameOf(CartItemProductEntity p) => (p.product.name).trim();

    final names = products.map(nameOf).where((s) => s.isNotEmpty).toList();
    if (names.isEmpty) return '';

    if (names.length == 1) return names.first;
    if (names.length == 2) return '${names[0]} • ${names[1]}';
    return '${names[0]} • ${names[1]}  +${names.length - 2} more';
  }
}

/// ---------- STATUS → UI MAPPING ----------

class OrderStatusUi {
  final String headerLabel;
  final Color color;
  final IconData leadingIcon;
  final List<_Step> steps;
  final int activeIndex;

  const OrderStatusUi({
    required this.headerLabel,
    required this.color,
    required this.leadingIcon,
    required this.steps,
    required this.activeIndex,
  });

  static OrderStatusUi fromStatus(OrderStatuses status) {
    const steps = <_Step>[
      _Step('Received', Icons.receipt_long),
      _Step('Approval', Icons.hourglass_bottom),
      _Step('Brewing', Icons.local_cafe),
      _Step('Delivery', Icons.delivery_dining),
      _Step('Completed', Icons.inventory_2),
    ];

    int idx;
    String label;
    Color color;
    IconData icon;

    switch (status) {
      case OrderStatuses.pending:
        idx = 0;
        label = 'Order received';
        color = const Color(0xFF6B7280);
        icon = Icons.receipt_long;
        break;

      case OrderStatuses.waitingClientApproval:
        idx = 1;
        label = 'Waiting approval';
        color = const Color(0xFF2D7FE8);
        icon = Icons.hourglass_bottom;
        break;

      case OrderStatuses.inProgress:
        idx = 2;
        label = 'Brewing';
        color = const Color(0xFFEB7A2D);
        icon = Icons.local_cafe;
        break;

      case OrderStatuses.onDelivery:
        idx = 3;
        label = 'On the way';
        color = const Color(0xFF19A05B);
        icon = Icons.delivery_dining;
        break;

      case OrderStatuses.completed:
        idx = 4;
        label = 'Delivered';
        color = const Color(0xFF16A34A);
        icon = Icons.check_circle;
        break;

      case OrderStatuses.canceled:
        idx = 0;
        label = 'Canceled';
        color = const Color(0xFFDC2626);
        icon = Icons.cancel;
        break;

      case OrderStatuses.rejected:
        idx = 0;
        label = 'Rejected';
        color = const Color(0xFFDC2626);
        icon = Icons.block;
        break;

      default:
        idx = 0;
        label = 'Updated';
        color = const Color(0xFF6B7280);
        icon = Icons.info;
    }

    return OrderStatusUi(
      headerLabel: label,
      color: color,
      leadingIcon: icon,
      steps: steps,
      activeIndex: idx,
    );
  }
}

class _Step {
  final String label;
  final IconData icon;
  const _Step(this.label, this.icon);
}

class _OrderStepsRow extends StatelessWidget {
  final List<_Step> steps;
  final int activeIndex;
  final Color activeColor;

  const _OrderStepsRow({
    required this.steps,
    required this.activeIndex,
    required this.activeColor,
  });

  @override
  Widget build(BuildContext context) {
    final idx = activeIndex.clamp(0, steps.length - 1);
    final progress = (idx + 1) / steps.length;

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(steps.length, (i) {
            final isActiveOrDone = i <= idx;
            return Icon(
              steps[i].icon,
              size: 18, // ✅ smaller icons
              color: isActiveOrDone ? activeColor : const Color(0xFFBDBDBD),
            );
          }),
        ),
        const SizedBox(height: 6),
        ClipRRect(
          borderRadius: BorderRadius.circular(999),
          child: SizedBox(
            height: 5, // ✅ thinner bar
            child: LinearProgressIndicator(
              value: progress.clamp(0, 1),
              backgroundColor: const Color(0xFFE5E7EB),
              valueColor: AlwaysStoppedAnimation<Color>(activeColor),
            ),
          ),
        ),
      ],
    );
  }
}

class _TimestampChip extends StatelessWidget {
  final String text;
  const _TimestampChip({required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4), // ✅ smaller chip
      decoration: BoxDecoration(
        color: const Color(0xFFF3F4F6),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 11, // ✅ smaller
          fontWeight: FontWeight.w700,
          color: Color(0xFF374151),
        ),
      ),
    );
  }
}