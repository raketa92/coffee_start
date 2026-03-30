import 'package:coffee_start/core/constants/constants.dart';
import 'package:coffee_start/features/orders/domain/entities/order.dart';
import 'package:coffee_start/features/orders/presentation/bloc/live_order_status/order_status_live_bloc.dart';
import 'package:coffee_start/features/orders/presentation/bloc/remote/orders/remote_orders_bloc.dart';
import 'package:coffee_start/features/orders/presentation/pages/order_card.dart';
import 'package:coffee_start/features/orders/presentation/pages/order_details.dart';
import 'package:coffee_start/injection_container.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OrdersList extends StatefulWidget {
  const OrdersList({super.key});

  @override
  State<OrdersList> createState() => _OrdersListState();
}

class _OrdersListState extends State<OrdersList> {
  final Set<String> _subscribedOrderGuids = {};
  OrderStatusLiveBloc? _liveBloc;

  OrdersFilterTab _tab = OrdersFilterTab.inProgress;

  bool _isTerminal(OrderStatuses s) =>
      s == OrderStatuses.completed ||
      s == OrderStatuses.canceled ||
      s == OrderStatuses.rejected;

  bool _isCancelledOrRejected(OrderStatuses s) =>
      s == OrderStatuses.canceled || s == OrderStatuses.rejected;

  bool _isCompleted(OrderStatuses s) => s == OrderStatuses.completed;

  bool _isInProgress(OrderStatuses s) => !_isTerminal(s);

  List<OrderEntity> _applyFilter(
      List<OrderEntity> orders, OrderStatusLiveState liveState) {
    // IMPORTANT: use effective status (live overrides server)
    bool matches(OrderEntity o) {
      final s = _effectiveStatus(o, liveState);
      switch (_tab) {
        case OrdersFilterTab.inProgress:
          return _isInProgress(s);
        case OrdersFilterTab.completed:
          return _isCompleted(s);
        case OrdersFilterTab.cancelled:
          return _isCancelledOrRejected(s);
      }
    }

    final filtered = orders.where(matches).toList();

    filtered.sort((a, b) => b.date.compareTo(a.date));

    return filtered;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _liveBloc ??= context.read<OrderStatusLiveBloc>();
  }

  @override
  void dispose() {
    for (final orderGuid in _subscribedOrderGuids) {
      _liveBloc?.add(OrderStatusLiveUnsubscribe(orderGuid));
    }
    _subscribedOrderGuids.clear();
    _liveBloc?.add(const OrderStatusLiveDisconnect());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<RemoteOrdersBloc>()..add(const GetOrders()),
      child: Scaffold(
        appBar: _appBar(),
        body: BlocBuilder<RemoteOrdersBloc, RemoteOrdersState>(
          builder: (context, state) {
            if (state is RemoteOrdersInitial) {
              return _emptyOrdersView();
            }
            if (state is RemoteOrdersLoading) {
              return const Center(child: CupertinoActivityIndicator());
            }
            if (state is RemoteOrdersError) {
              return _errorView();
            }
            if (state is RemoteOrdersLoaded) {
              final orders = state.orders;
              if (orders.isEmpty) {
                return _emptyOrdersView();
              }
              _syncSubscriptions(context, orders);
              return BlocBuilder<OrderStatusLiveBloc, OrderStatusLiveState>(
                builder: (context, liveState) {
                  final filtered = _applyFilter(orders, liveState);
                  return Column(
                    children: [
                      Expanded(
                        child: filtered.isEmpty
                            ? _emptyFilteredView()
                            : ordersListView(filtered, liveState),
                      ),
                    ],
                  );
                },
              );
            }
            return const Center(child: Text('Something went wrong.'));
          },
        ),
      ),
    );
  }

  Widget _emptyFilteredView() {
    String msg;
    switch (_tab) {
      case OrdersFilterTab.inProgress:
        msg = 'No active orders.';
        break;
      case OrdersFilterTab.completed:
        msg = 'No completed orders yet.';
        break;
      case OrdersFilterTab.cancelled:
        msg = 'No cancelled/rejected orders.';
        break;
    }
    return Center(
      child: Text(msg,
          style: const TextStyle(fontSize: 16, color: Colors.black54)),
    );
  }

  Widget ordersListView(
    List<OrderEntity> orders,
    OrderStatusLiveState liveState,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: ListView.separated(
        itemCount: orders.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final order = orders[index];
          final status = _effectiveStatus(order, liveState);
          return GrabStyleOrderCard(
            order: order,
            status: status,
            onTap: () => _navigateToOrderDetails(context, order),
          );
        },
      ),
    );
  }

  _appBar() {
    return AppBar(
      title: const Text('Orders', style: TextStyle(fontSize: 18)),
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(56),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 0, 12, 10),
          child: _OrdersFilterBar(
            value: _tab,
            onChanged: (v) => setState(() => _tab = v),
          ),
        ),
      ),
    );
  }

  Widget _emptyOrdersView() {
    return const Center(
      child: Text(
        'No orders found.',
        style: TextStyle(fontSize: 16, color: Colors.black54),
      ),
    );
  }

  Widget _errorView() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.error_outline, size: 50, color: Colors.red),
          const SizedBox(height: 10),
          const Text(
            'An error occurred!',
            style: TextStyle(fontSize: 16, color: Colors.black54),
          ),
          TextButton(
            onPressed: () {
              context.read<RemoteOrdersBloc>().add(const GetOrders());
            },
            child: const Text(
              'Retry',
              style: TextStyle(color: Colors.blue),
            ),
          ),
        ],
      ),
    );
  }

  void _syncSubscriptions(BuildContext context, List<OrderEntity> orders) {
    final liveBloc = _liveBloc;
    if (liveBloc == null) return;
    final next = orders.map((order) => order.guid).toSet();

    for (final orderGuid in next.difference(_subscribedOrderGuids)) {
      liveBloc.add(OrderStatusLiveSubscribe(orderGuid));
    }
    for (final orderGuid in _subscribedOrderGuids.difference(next)) {
      liveBloc.add(OrderStatusLiveUnsubscribe(orderGuid));
    }

    _subscribedOrderGuids
      ..clear()
      ..addAll(next);
  }

  OrderStatuses _effectiveStatus(
    OrderEntity order,
    OrderStatusLiveState liveState,
  ) {
    return liveState.statuses[order.guid] ?? order.status;
  }
}

Future<void> _navigateToOrderDetails(
    BuildContext context, OrderEntity order) async {
  final isUpdated = await Navigator.push(
    context,
    MaterialPageRoute(builder: (context) => OrderDetails(order: order)),
  );

  if (!context.mounted) return;
  if (isUpdated == true) {
    context.read<RemoteOrdersBloc>().add(const GetOrders());
  }
}

class _OrdersFilterBar extends StatelessWidget {
  final OrdersFilterTab value;
  final ValueChanged<OrdersFilterTab> onChanged;

  const _OrdersFilterBar({
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.black12),
      ),
      child: Row(
        children: [
          Expanded(
              child: _segButton(
                  context, OrdersFilterTab.inProgress, 'In progress')),
          const SizedBox(width: 6),
          Expanded(
              child:
                  _segButton(context, OrdersFilterTab.completed, 'Completed')),
          const SizedBox(width: 6),
          Expanded(
              child:
                  _segButton(context, OrdersFilterTab.cancelled, 'Cancelled')),
        ],
      ),
    );
  }

  Widget _segButton(BuildContext context, OrdersFilterTab tab, String text) {
    final selected = value == tab;
    return GestureDetector(
      onTap: () => onChanged(tab),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: selected ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
          boxShadow: selected
              ? const [
                  BoxShadow(
                      color: Color(0x14000000),
                      blurRadius: 8,
                      offset: Offset(0, 3))
                ]
              : null,
        ),
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              fontWeight: FontWeight.w800,
              fontSize: 13,
              color: selected ? Colors.black : Colors.black54,
            ),
          ),
        ),
      ),
    );
  }
}
