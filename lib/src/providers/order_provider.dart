import 'package:flutter/material.dart';
import 'package:restaurant_app/src/models/order_model.dart';
import 'package:restaurant_app/src/services/order_service.dart';


class OrderProvider with ChangeNotifier {
  final OrderService _orderService = OrderService();
  List<Order> _orders = [];
  List<Order> _userOrders = [];
  bool _isLoading = false;

  List<Order> get orders => _orders;
  List<Order> get userOrders => _userOrders;
  bool get isLoading => _isLoading;

  Future<void> placeOrder(Order order) async {
    _isLoading = true;
    notifyListeners();

    try {
      await _orderService.placeOrder(order);
      _orders.insert(0, order);
      _userOrders.insert(0, order);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadOrders() async {
    _isLoading = true;
    notifyListeners();

    try {
      _orders = await _orderService.getOrders();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadUserOrders(String userId) async {
    _isLoading = true;
    notifyListeners();

    try {
      _userOrders = await _orderService.getUserOrders(userId);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> updateOrderStatus(
      String orderId, OrderStatus status) async {
    _isLoading = true;
    notifyListeners();

    try {
      await _orderService.updateOrderStatus(orderId, status);
      
      // Update local lists
      final orderIndex = _orders.indexWhere((order) => order.id == orderId);
      if (orderIndex != -1) {
        _orders[orderIndex] = Order(
          id: _orders[orderIndex].id,
          userId: _orders[orderIndex].userId,
          userName: _orders[orderIndex].userName,
          items: _orders[orderIndex].items,
          totalAmount: _orders[orderIndex].totalAmount,
          status: status,
          orderDate: _orders[orderIndex].orderDate,
          deliveryAddress: _orders[orderIndex].deliveryAddress,
          specialInstructions: _orders[orderIndex].specialInstructions,
          paymentMethod: _orders[orderIndex].paymentMethod,
          isPaid: _orders[orderIndex].isPaid,
          assignedStaffId: _orders[orderIndex].assignedStaffId,
        );
      }

      final userOrderIndex = _userOrders.indexWhere((order) => order.id == orderId);
      if (userOrderIndex != -1) {
        _userOrders[userOrderIndex] = Order(
          id: _userOrders[userOrderIndex].id,
          userId: _userOrders[userOrderIndex].userId,
          userName: _userOrders[userOrderIndex].userName,
          items: _userOrders[userOrderIndex].items,
          totalAmount: _userOrders[userOrderIndex].totalAmount,
          status: status,
          orderDate: _userOrders[userOrderIndex].orderDate,
          deliveryAddress: _userOrders[userOrderIndex].deliveryAddress,
          specialInstructions: _userOrders[userOrderIndex].specialInstructions,
          paymentMethod: _userOrders[userOrderIndex].paymentMethod,
          isPaid: _userOrders[userOrderIndex].isPaid,
          assignedStaffId: _userOrders[userOrderIndex].assignedStaffId,
        );
      }
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<List<Order>> getKitchenOrders() async {
    return await _orderService.getKitchenOrders();
  }
}