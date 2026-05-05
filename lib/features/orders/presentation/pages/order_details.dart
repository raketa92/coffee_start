import 'dart:async';

import 'package:coffee_start/core/constants/constants.dart';
import 'package:coffee_start/core/utils/formatters.dart';
import 'package:coffee_start/core/widgets/cart_product_list.dart';
import 'package:coffee_start/features/orders/domain/entities/order.dart';
import 'package:coffee_start/features/orders/presentation/bloc/live_order_status/order_status_live_bloc.dart';
import 'package:coffee_start/features/orders/presentation/bloc/remote/orders/remote_orders_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

class OrderDetails extends StatefulWidget {
  final OrderEntity order;

  const OrderDetails({super.key, required this.order});

  @override
  State<OrderDetails> createState() => _OrderDetailsState();
}

class _OrderDetailsState extends State<OrderDetails>
    with TickerProviderStateMixin {
  late OrderEntity order;
  late OrderStatuses orderStatus;

  OrderStatusLiveBloc? _liveBloc;
  bool _didSubscribe = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final liveBloc = _liveBloc ?? context.read<OrderStatusLiveBloc>();
    _liveBloc = liveBloc;
    if (!_didSubscribe) {
      liveBloc.add(OrderStatusLiveSubscribe(order.guid));
      _didSubscribe = true;
    }
  }

  @override
  void initState() {
    super.initState();
    order = widget.order;
    orderStatus = widget.order.status;
  }

  @override
  void dispose() {
    _liveBloc?.add(OrderStatusLiveUnsubscribe(order.guid));
    super.dispose();
  }

  Future<void> _onRefresh() async {
    context.read<RemoteOrdersBloc>().add(CheckOrderStatus(order.guid));
    await Future.delayed(const Duration(milliseconds: 700));
  }

  bool get _isCancelable {
    return orderStatus != OrderStatuses.completed &&
        orderStatus != OrderStatuses.canceled &&
        orderStatus != OrderStatuses.rejected;
  }

  void _onCancelOrder() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
      ),
      builder: (ctx) {
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Cancel this order?',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900),
              ),
              const SizedBox(height: 10),
              const Text(
                'This action cannot be undone.',
                style: TextStyle(
                    color: Colors.black54, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(ctx),
                      child: const Text('Keep order'),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFEF4444),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                      onPressed: () {
                        Navigator.pop(ctx);
                        // TODO: call cancel API
                        // context.read<RemoteOrdersBloc>().add(CancelOrder(order.guid));
                      },
                      child: const Text('Cancel',
                          style: TextStyle(fontWeight: FontWeight.w900)),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final dt = order.date.toLocal();
    final formattedDate = DateFormat('dd.MM.yyyy • HH:mm').format(dt);

    final statusText = getOrderStatus(orderStatus);
    final statusColor = _statusColor(orderStatus);

    return Scaffold(
      backgroundColor: const Color(0xFFF5F6F8),
      appBar: AppBar(
        title: const Text('Order Details',
            style: TextStyle(fontWeight: FontWeight.w800)),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context, true),
        ),
      ),
      bottomNavigationBar:
          _isCancelable ? _BottomCancelBar(onCancel: _onCancelOrder) : null,
      body: BlocListener<OrderStatusLiveBloc, OrderStatusLiveState>(
        listenWhen: (previous, current) {
          final prev = previous.statuses[order.guid];
          final next = current.statuses[order.guid];
          return prev != next && next != null;
        },
        listener: (context, state) {
          final nextStatus = state.statuses[order.guid];
          if (nextStatus != null) {
            setState(() => orderStatus = nextStatus);
          }
        },
        child: BlocConsumer<RemoteOrdersBloc, RemoteOrdersState>(
          listener: (context, state) {
            if (state is RemoteOrderStatusCheckCompleted) {
              setState(() => orderStatus = state.status);
            } else if (state is RemoteOrderError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.error.message ?? 'Error')),
              );
            }
          },
          builder: (context, state) {
            return Stack(
              children: [
                RefreshIndicator(
                  onRefresh: _onRefresh,
                  child: ListView(
                    padding: EdgeInsets.fromLTRB(
                      12,
                      12,
                      12,
                      _isCancelable ? 90 : 18,
                    ),
                    children: [
                      _Card(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(
                                  'Order #${order.orderNumber ?? "-"}',
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w900,
                                  ),
                                ),
                                const SizedBox(width: 10),
                                _StatusPill(
                                    text: statusText, color: statusColor),
                              ],
                            ),
                            const SizedBox(height: 10),
                            Row(
                              children: [
                                CircleAvatar(
                                  radius: 16,
                                  backgroundColor: const Color(0xFFF3F4F6),
                                  child: Icon(
                                    _statusIcon(orderStatus),
                                    size: 18,
                                    color: const Color(0xFF374151),
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Text(
                                    order.shopName,
                                    style: const TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w800,
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                _InfoChip(
                                  icon: Icons.star,
                                  text: order.rating.toStringAsFixed(1),
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            _MetaRow(
                              icon: Icons.calendar_today,
                              label: 'Order date',
                              value: formattedDate,
                            ),
                            const SizedBox(height: 6),
                            _MetaRow(
                              icon: Icons.schedule,
                              label: 'Delivery window',
                              value: order.deliveryTime.isEmpty
                                  ? '—'
                                  : order.deliveryTime,
                            ),
                            const SizedBox(height: 6),
                            _MetaRow(
                              icon: Icons.payments,
                              label: 'Total',
                              value:
                                  '${order.totalPrice.toStringAsFixed(2)} TMT',
                              valueStyle:
                                  const TextStyle(fontWeight: FontWeight.w900),
                            ),
                            const SizedBox(height: 12),
                            _OrderProgressMini(
                                status: orderStatus, activeColor: statusColor),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 4),
                        child: Text(
                          'Order Items',
                          style: TextStyle(
                              fontSize: 16, fontWeight: FontWeight.w900),
                        ),
                      ),
                      const SizedBox(height: 8),
                      _Card(
                        padding: const EdgeInsets.all(10),
                        child: SizedBox(
                          height: 320,
                          child:
                              CartProductList(products: widget.order.products),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Color _statusColor(OrderStatuses s) {
    switch (s) {
      case OrderStatuses.pending:
        return const Color(0xFF6B7280);
      case OrderStatuses.waitingClientApproval:
        return const Color(0xFF2D7FE8);
      case OrderStatuses.inProgress:
        return const Color(0xFFEB7A2D);
      case OrderStatuses.onDelivery:
        return const Color(0xFF19A05B);
      case OrderStatuses.completed:
        return const Color(0xFF16A34A);
      case OrderStatuses.canceled:
      case OrderStatuses.rejected:
        return const Color(0xFFDC2626);
      default:
        return const Color(0xFF6B7280);
    }
  }

  IconData _statusIcon(OrderStatuses s) {
    switch (s) {
      case OrderStatuses.pending:
        return Icons.receipt_long;
      case OrderStatuses.waitingClientApproval:
        return Icons.hourglass_bottom;
      case OrderStatuses.inProgress:
        return Icons.local_cafe;
      case OrderStatuses.onDelivery:
        return Icons.delivery_dining;
      case OrderStatuses.completed:
        return Icons.check_circle;
      case OrderStatuses.canceled:
        return Icons.cancel;
      case OrderStatuses.rejected:
        return Icons.block;
      default:
        return Icons.info;
    }
  }
}

/// ---------- UI PARTS ----------

class _BottomCancelBar extends StatelessWidget {
  final VoidCallback onCancel;

  const _BottomCancelBar({required this.onCancel});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 16),
      decoration: const BoxDecoration(
        color: Color(0xFFF5F6F8),
        border: Border(top: BorderSide(color: Colors.black12)),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 52,
          width: double.infinity,
          child: ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFEF4444),
              foregroundColor: Colors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14)),
            ),
            onPressed: onCancel,
            icon: const Icon(Icons.cancel_outlined),
            label: const Text(
              'Cancel Order',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900),
            ),
          ),
        ),
      ),
    );
  }
}

class _Card extends StatelessWidget {
  final Widget child;
  final EdgeInsets padding;

  const _Card({
    required this.child,
    this.padding = const EdgeInsets.all(14),
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: const Color(0xFFF7F7FA),
      borderRadius: BorderRadius.circular(14),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: Colors.black12),
        ),
        padding: padding,
        child: child,
      ),
    );
  }
}

class _StatusPill extends StatelessWidget {
  final String text;
  final Color color;

  const _StatusPill({required this.text, required this.color});

  @override
  Widget build(BuildContext context) {
    final bg = color.withAlpha(12);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: color.withAlpha(25)),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 12.5,
          fontWeight: FontWeight.w900,
          color: color,
        ),
        overflow: TextOverflow.ellipsis,
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  final IconData icon;
  final String text;

  const _InfoChip({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white.withAlpha(65),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: Colors.black12),
      ),
      child: Row(
        children: [
          Icon(icon, size: 14, color: const Color(0xFF6B7280)),
          const SizedBox(width: 6),
          Text(
            text,
            style: const TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w900,
              color: Color(0xFF374151),
            ),
          ),
        ],
      ),
    );
  }
}

class _MetaRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final TextStyle? valueStyle;

  const _MetaRow({
    required this.icon,
    required this.label,
    required this.value,
    this.valueStyle,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 16, color: const Color(0xFF6B7280)),
        const SizedBox(width: 8),
        SizedBox(
          width: 110,
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: Color(0xFF6B7280),
            ),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: valueStyle ??
                const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF111827),
                ),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}

class _OrderProgressMini extends StatelessWidget {
  final OrderStatuses status;
  final Color activeColor;

  const _OrderProgressMini({
    required this.status,
    required this.activeColor,
  });

  @override
  Widget build(BuildContext context) {
    const steps = <IconData>[
      Icons.receipt_long,
      Icons.hourglass_bottom,
      Icons.local_cafe,
      Icons.delivery_dining,
      Icons.inventory_2,
    ];

    final idx = _activeIndex(status).clamp(0, steps.length - 1);
    final progress = (idx + 1) / steps.length;

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(steps.length, (i) {
            final isActive = i <= idx;
            return Icon(
              steps[i],
              size: 18,
              color: isActive ? activeColor : const Color(0xFFBDBDBD),
            );
          }),
        ),
        const SizedBox(height: 6),
        ClipRRect(
          borderRadius: BorderRadius.circular(999),
          child: SizedBox(
            height: 5,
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

  int _activeIndex(OrderStatuses s) {
    switch (s) {
      case OrderStatuses.pending:
        return 0;
      case OrderStatuses.waitingClientApproval:
        return 1;
      case OrderStatuses.inProgress:
        return 2;
      case OrderStatuses.onDelivery:
        return 3;
      case OrderStatuses.completed:
        return 4;
      case OrderStatuses.canceled:
      case OrderStatuses.rejected:
        return 0;
      default:
        return 0;
    }
  }
}
