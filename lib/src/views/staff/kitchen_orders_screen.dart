import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:restaurant_app/src/models/order_model.dart';
import 'package:restaurant_app/src/providers/order_provider.dart';
import 'package:restaurant_app/src/widgets/primary_button.dart';

class KitchenOrdersScreen extends StatefulWidget {
  const KitchenOrdersScreen({super.key});

  @override
  State<KitchenOrdersScreen> createState() => _KitchenOrdersScreenState();
}

class _KitchenOrdersScreenState extends State<KitchenOrdersScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadKitchenOrders();
    });
  }

  Future<void> _loadKitchenOrders() async {
    final orderProvider = Provider.of<OrderProvider>(context, listen: false);
    await orderProvider.loadOrders();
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

        title: const Text('Kitchen Orders'),
      ),
      body: orderProvider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : _buildKitchenOrders(orderProvider),
    );
  }

  Widget _buildKitchenOrders(OrderProvider orderProvider) {
    final kitchenOrders = orderProvider.orders
        .where(
          (order) =>
              order.status == OrderStatus.confirmed ||
              order.status == OrderStatus.preparing,
        )
        .toList();

    if (kitchenOrders.isEmpty) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.check_circle_outline, size: 80, color: Colors.green),
            SizedBox(height: 16),
            Text(
              'No pending kitchen orders',
              style: TextStyle(fontSize: 18, color: Colors.grey),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      itemCount: kitchenOrders.length,
      itemBuilder: (context, index) {
        final order = kitchenOrders[index];
        return Card(
          margin: const EdgeInsets.all(8),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Order Header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Order #${order.id.substring(0, 8)}',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Chip(
                      label: Text(order.statusText),
                      backgroundColor: order.statusColor.withOpacity(0.1),
                      labelStyle: TextStyle(color: order.statusColor),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  'Customer: ${order.userName}',
                  style: const TextStyle(color: Colors.grey),
                ),
                Text(
                  'Order Time: ${order.orderDate.hour}:${order.orderDate.minute.toString().padLeft(2, '0')}',
                  style: const TextStyle(color: Colors.grey),
                ),

                // Order Items
                const Divider(),
                const SizedBox(height: 8),
                const Text(
                  'Items to Prepare:',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),

                ...order.items.map((item) {
                  return Card(
                    color: Colors.grey[50],
                    child: Padding(
                      padding: const EdgeInsets.all(8),
                      child: Row(
                        children: [
                          Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              color: Colors.grey[200],
                            ),
                            child: const Icon(Icons.fastfood),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.food.name,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  'x${item.quantity}',
                                  style: const TextStyle(color: Colors.grey),
                                ),
                                if (item.specialInstructions != null)
                                  Text(
                                    'Note: ${item.specialInstructions}',
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: Colors.blueGrey,
                                    ),
                                  ),
                              ],
                            ),
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                '${item.food.preparationTime} min',
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.orange,
                                ),
                              ),
                              if (item.food.tags.isNotEmpty)
                                Chip(
                                  label: Text(item.food.tags.first),
                                  labelStyle: const TextStyle(fontSize: 10),
                                  padding: EdgeInsets.zero,
                                ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                }),

                // Action Buttons
                const SizedBox(height: 16),
                if (order.status == OrderStatus.confirmed)
                  PrimaryButton(
                    text: 'Start Preparing',
                    onPressed: () async {
                      await orderProvider.updateOrderStatus(
                        order.id,
                        OrderStatus.preparing,
                      );
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Order status updated to Preparing'),
                        ),
                      );
                    },
                  ),

                if (order.status == OrderStatus.preparing)
                  PrimaryButton(
                    text: 'Mark as Ready',
                    onPressed: () async {
                      await orderProvider.updateOrderStatus(
                        order.id,
                        OrderStatus.ready,
                      );
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Order status updated to Ready'),
                        ),
                      );
                    },
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}
