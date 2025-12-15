import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:restaurant_app/src/models/food_model.dart';

enum OrderStatus {
  pending,
  confirmed,
  preparing,
  ready,
  delivered,
  cancelled,
}

class Order {
  final String id;
  final String userId;
  final String userName;
  final List<CartItem> items;
  final double totalAmount;
  final OrderStatus status;
  final DateTime orderDate;
  final String? deliveryAddress;
  final String? specialInstructions;
  final String? paymentMethod;
  final bool isPaid;
  final String? assignedStaffId;

  Order({
    required this.id,
    required this.userId,
    required this.userName,
    required this.items,
    required this.totalAmount,
    this.status = OrderStatus.pending,
    DateTime? orderDate,
    this.deliveryAddress,
    this.specialInstructions,
    this.paymentMethod,
    this.isPaid = false,
    this.assignedStaffId,
  }) : orderDate = orderDate ?? DateTime.now();

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      id: json['id'] ?? '',
      userId: json['userId'] ?? '',
      userName: json['userName'] ?? '',
      items: List<CartItem>.from(
        (json['items'] ?? []).map((item) => CartItem(
              food: Food.fromJson(item['food']),
              quantity: item['quantity'] ?? 1,
              specialInstructions: item['specialInstructions'],
            )),
      ),
      totalAmount: (json['totalAmount'] ?? 0).toDouble(),
      status: OrderStatus.values[json['status'] ?? 0],
      orderDate: json['orderDate'] != null
          ? DateTime.parse(json['orderDate'])
          : DateTime.now(),
      deliveryAddress: json['deliveryAddress'],
      specialInstructions: json['specialInstructions'],
      paymentMethod: json['paymentMethod'],
      isPaid: json['isPaid'] ?? false,
      assignedStaffId: json['assignedStaffId'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'userName': userName,
      'items': items.map((item) => {
            'food': item.food.toJson(),
            'quantity': item.quantity,
            'specialInstructions': item.specialInstructions,
          }).toList(),
      'totalAmount': totalAmount,
      'status': status.index,
      'orderDate': orderDate.toIso8601String(),
      'deliveryAddress': deliveryAddress,
      'specialInstructions': specialInstructions,
      'paymentMethod': paymentMethod,
      'isPaid': isPaid,
      'assignedStaffId': assignedStaffId,
    };
  }

  String get statusText {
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

  Color get statusColor {
    switch (status) {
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