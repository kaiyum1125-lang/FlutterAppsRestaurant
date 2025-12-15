import 'package:flutter/material.dart';
import 'package:restaurant_app/src/models/food_model.dart';


class CartProvider with ChangeNotifier {
  final List<CartItem> _cartItems = [];
  bool _isLoading = false;

  List<CartItem> get cartItems => _cartItems;
  bool get isLoading => _isLoading;
  bool get hasItems => _cartItems.isNotEmpty;

  double get totalAmount {
    return _cartItems.fold(
      0,
      (sum, item) => sum + item.totalPrice,
    );
  }

  int get totalItems {
    return _cartItems.fold(
      0,
      (sum, item) => sum + item.quantity,
    );
  }

  void addToCart(Food food, {int quantity = 1, String? specialInstructions}) {
    final existingIndex =
        _cartItems.indexWhere((item) => item.food.id == food.id);

    if (existingIndex != -1) {
      _cartItems[existingIndex].quantity += quantity;
      if (specialInstructions != null) {
        _cartItems[existingIndex].specialInstructions = specialInstructions;
      }
    } else {
      _cartItems.add(CartItem(
        food: food,
        quantity: quantity,
        specialInstructions: specialInstructions,
      ));
    }
    notifyListeners();
  }

  void removeFromCart(String foodId) {
    _cartItems.removeWhere((item) => item.food.id == foodId);
    notifyListeners();
  }

  void updateQuantity(String foodId, int quantity) {
    if (quantity <= 0) {
      removeFromCart(foodId);
      return;
    }

    final index = _cartItems.indexWhere((item) => item.food.id == foodId);
    if (index != -1) {
      _cartItems[index].quantity = quantity;
      notifyListeners();
    }
  }

  void updateSpecialInstructions(String foodId, String instructions) {
    final index = _cartItems.indexWhere((item) => item.food.id == foodId);
    if (index != -1) {
      _cartItems[index].specialInstructions = instructions;
      notifyListeners();
    }
  }

  void clearCart() {
    _cartItems.clear();
    notifyListeners();
  }
}