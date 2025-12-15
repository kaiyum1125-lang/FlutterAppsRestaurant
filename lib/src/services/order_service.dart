

import 'package:restaurant_app/src/models/order_model.dart';

class OrderService {
  final List<Order> _orders = [];

  Future<void> placeOrder(Order order) async {
    await Future.delayed(const Duration(seconds: 1));
    _orders.insert(0, order);
  }

  Future<List<Order>> getOrders() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return _orders;
  }

  Future<List<Order>> getUserOrders(String userId) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return _orders.where((order) => order.userId == userId).toList();
  }

  Future<void> updateOrderStatus(String orderId, OrderStatus status) async {
    await Future.delayed(const Duration(seconds: 1));
    final index = _orders.indexWhere((order) => order.id == orderId);
    if (index != -1) {
      _orders[index] = Order(
        id: _orders[index].id,
        userId: _orders[index].userId,
        userName: _orders[index].userName,
        items: _orders[index].items,
        totalAmount: _orders[index].totalAmount,
        status: status,
        orderDate: _orders[index].orderDate,
        deliveryAddress: _orders[index].deliveryAddress,
        specialInstructions: _orders[index].specialInstructions,
        paymentMethod: _orders[index].paymentMethod,
        isPaid: _orders[index].isPaid,
        assignedStaffId: _orders[index].assignedStaffId,
      );
    }
  }

  Future<List<Order>> getKitchenOrders() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return _orders
        .where((order) =>
            order.status == OrderStatus.confirmed ||
            order.status == OrderStatus.preparing)
        .toList();
  }
}