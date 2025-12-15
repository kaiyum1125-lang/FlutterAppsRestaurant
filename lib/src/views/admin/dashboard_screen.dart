import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:restaurant_app/src/providers/order_provider.dart';
import 'package:restaurant_app/src/widgets/primary_button.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final orderProvider = Provider.of<OrderProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => context.go('/login'),
          ),
        ],
      ),

      // 🔑 CustomScrollView prevents ALL overflow
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            // ================== STATS GRID ==================
            // SliverPadding(
            //   padding: const EdgeInsets.all(16),
            //   sliver: SliverGrid(
            //     gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            //       crossAxisCount: 2,
            //       crossAxisSpacing: 16,
            //       mainAxisSpacing: 16,
            //       childAspectRatio: 1.3, // 🔑 FIXED
            //     ),
            //     delegate: SliverChildListDelegate([
            //       _buildStatCard(
            //         'Total Orders',
            //         '24',
            //         Icons.shopping_bag,
            //         Colors.blue,
            //       ),
            //       _buildStatCard(
            //         'Pending Orders',
            //         '5',
            //         Icons.pending_actions,
            //         Colors.orange,
            //       ),
            //       _buildStatCard(
            //         'Today\'s Revenue',
            //         '\$1,234',
            //         Icons.attach_money,
            //         Colors.green,
            //       ),
            //       _buildStatCard(
            //         'Active Users',
            //         '42',
            //         Icons.people,
            //         Colors.purple,
            //       ),
            //     ]),
            //   ),
            // ),
            SliverPadding(
              padding: const EdgeInsets.all(16),
              sliver: SliverGrid(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 1.3,
                ),
                delegate: SliverChildBuilderDelegate((context, index) {
                  final stats = [
                    {
                      'title': 'Total Orders',
                      'value': '24',
                      'icon': Icons.shopping_bag,
                      'color': Colors.blue,
                    },
                    {
                      'title': 'Pending Orders',
                      'value': '5',
                      'icon': Icons.pending_actions,
                      'color': Colors.orange,
                    },
                    {
                      'title': 'Today\'s Revenue',
                      'value': '\$1,234',
                      'icon': Icons.attach_money,
                      'color': Colors.green,
                    },
                    {
                      'title': 'Active Users',
                      'value': '42',
                      'icon': Icons.people,
                      'color': Colors.purple,
                    },
                  ];

                  final item = stats[index];

                  return _buildStatCard(
                    item['title'] as String,
                    item['value'] as String,
                    item['icon'] as IconData,
                    item['color'] as Color,
                  );
                }, childCount: 4),
              ),
            ),

            // ================== QUICK ACTIONS ==================
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              sliver: SliverToBoxAdapter(
                child: Text(
                  'Quick Actions',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 16)),

            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              sliver: SliverToBoxAdapter(
                child: Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    PrimaryButton(
                      text: 'Add Food Item',
                      icon: Icons.add,
                      width: 180,
                      onPressed: () => context.go('/admin/add-food'),
                    ),
                    PrimaryButton(
                      text: 'Manage Orders',
                      icon: Icons.list_alt,
                      width: 180,
                      onPressed: () => context.go('/admin/manage-orders'),
                    ),
                    PrimaryButton(
                      text: 'View Reports',
                      icon: Icons.analytics,
                      width: 180,
                      onPressed: () {},
                    ),
                    PrimaryButton(
                      text: 'Manage Users',
                      icon: Icons.people,
                      width: 180,
                      onPressed: () {},
                    ),
                  ],
                ),
              ),
            ),

            const SliverToBoxAdapter(child: SizedBox(height: 24)),

            // ================== RECENT ORDERS ==================
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              sliver: SliverToBoxAdapter(
                child: Text(
                  'Recent Orders',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 12)),

            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              sliver: SliverToBoxAdapter(
                child: Card(
                  child: SizedBox(
                    height: 360, // 🔑 FIXED HEIGHT
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: orderProvider.isLoading
                          ? const Center(child: CircularProgressIndicator())
                          : orderProvider.orders.isEmpty
                          ? const Center(child: Text('No orders yet'))
                          : ListView.builder(
                              itemCount: orderProvider.orders.take(5).length,
                              itemBuilder: (context, index) {
                                final order = orderProvider.orders[index];
                                return ListTile(
                                  title: Text(order.userName),
                                  subtitle: Text(
                                    'Order #${order.id.substring(0, 8)}',
                                  ),
                                );
                              },
                            ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ================== STAT CARD ==================
  Widget _buildStatCard(
    String title,
    String value,
    IconData icon,
    Color color,
  ) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min, // 🔑 FIX
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, color: color, size: 32),
              const SizedBox(height: 8),
              Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 14, color: Colors.grey),
              ),
              const SizedBox(height: 4),
              Text(
                value,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
