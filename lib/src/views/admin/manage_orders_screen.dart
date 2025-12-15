import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:restaurant_app/src/models/order_model.dart';
import 'package:restaurant_app/src/providers/order_provider.dart';

class ManageOrdersScreen extends StatefulWidget {
  const ManageOrdersScreen({super.key});

  @override
  State<ManageOrdersScreen> createState() => _ManageOrdersScreenState();
}

class _ManageOrdersScreenState extends State<ManageOrdersScreen> {
  OrderStatus? _selectedStatusFilter;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<OrderProvider>(context, listen: false).loadOrders();
    });
  }

  @override
  Widget build(BuildContext context) {
    final orderProvider = Provider.of<OrderProvider>(context);

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            context.go('/dashboard');
          },
        ),
        title: const Text('Manage Orders'),
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text('Filter Orders'),
                  content: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: OrderStatus.values.map((status) {
                      return RadioListTile<OrderStatus?>(
                        title: Text(_getStatusText(status)),
                        value: status,
                        groupValue: _selectedStatusFilter,
                        onChanged: (value) {
                          setState(() {
                            _selectedStatusFilter = value;
                          });
                          Navigator.pop(context);
                        },
                      );
                    }).toList(),
                  ),
                  actions: [
                    TextButton(
                      onPressed: () {
                        setState(() {
                          _selectedStatusFilter = null;
                        });
                        Navigator.pop(context);
                      },
                      child: const Text('Clear Filter'),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
      body: orderProvider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : _buildOrderList(orderProvider),
    );
  }

  Widget _buildOrderList(OrderProvider orderProvider) {
    List<Order> filteredOrders = orderProvider.orders;

    if (_selectedStatusFilter != null) {
      filteredOrders = orderProvider.orders
          .where((order) => order.status == _selectedStatusFilter)
          .toList();
    }

    return ListView.builder(
      itemCount: filteredOrders.length,
      itemBuilder: (context, index) {
        final order = filteredOrders[index];
        return Card(
          margin: const EdgeInsets.all(8),
          child: ExpansionTile(
            leading: CircleAvatar(
              backgroundColor: order.statusColor.withOpacity(0.2),
              child: Icon(Icons.shopping_bag, color: order.statusColor),
            ),
            title: Text('Order #${order.id.substring(0, 8)}'),
            subtitle: Text(
              '${order.userName} • \$${order.totalAmount.toStringAsFixed(2)}',
            ),
            trailing: Chip(
              label: Text(
                order.statusText,
                style: TextStyle(color: order.statusColor),
              ),
              backgroundColor: order.statusColor.withOpacity(0.1),
            ),
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Order Items
                    const Text(
                      'Order Items:',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    ...order.items.map((item) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                '${item.food.name} x${item.quantity}',
                              ),
                            ),
                            Text('\$${item.totalPrice.toStringAsFixed(2)}'),
                          ],
                        ),
                      );
                    }),
                    const Divider(),

                    // Order Details
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Order Time:'),
                        Text(
                          '${order.orderDate.hour}:${order.orderDate.minute.toString().padLeft(2, '0')}',
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),

                    if (order.deliveryAddress != null) ...[
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Delivery Address:'),
                          Expanded(
                            child: Text(
                              order.deliveryAddress!,
                              textAlign: TextAlign.end,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                    ],

                    if (order.specialInstructions != null) ...[
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Special Instructions:'),
                          Expanded(
                            child: Text(
                              order.specialInstructions!,
                              textAlign: TextAlign.end,
                              style: const TextStyle(
                                fontStyle: FontStyle.italic,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                    ],

                    // Status Update Buttons
                    const Divider(),
                    const SizedBox(height: 8),
                    const Text(
                      'Update Status:',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),

                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: OrderStatus.values.map((status) {
                        return ElevatedButton(
                          onPressed: () async {
                            await orderProvider.updateOrderStatus(
                              order.id,
                              status,
                            );
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  'Order status updated to ${_getStatusText(status)}',
                                ),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: order.status == status
                                ? status.color.withOpacity(0.2)
                                : null,
                            foregroundColor: order.status == status
                                ? status.color
                                : null,
                          ),
                          child: Text(_getStatusText(status)),
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  String _getStatusText(OrderStatus status) {
    switch (status) {
      case OrderStatus.pending:
        return 'Pending';
      case OrderStatus.confirmed:
        return 'Confirmed';
      case OrderStatus.preparing:
        return 'Preparing';
      case OrderStatus.ready:
        return 'Ready';
      case OrderStatus.delivered:
        return 'Delivered';
      case OrderStatus.cancelled:
        return 'Cancelled';
    }
  }
}

extension OrderStatusExtension on OrderStatus {
  Color get color {
    switch (this) {
      case OrderStatus.pending:
        return Colors.orange;
      case OrderStatus.confirmed:
        return Colors.blue;
      case OrderStatus.preparing:
        return Colors.purple;
      case OrderStatus.ready:
        return Colors.green;
      case OrderStatus.delivered:
        return Colors.teal;
      case OrderStatus.cancelled:
        return Colors.red;
    }
  }
}
