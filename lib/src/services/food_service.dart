import 'package:restaurant_app/src/models/category_model.dart';

// import 'package:flutter/foundation.dart' hide Category;
import 'package:restaurant_app/src/models/food_model.dart';

class FoodService {
  // Mock data for demonstration
  final List<Category> _categories = [
    Category(id: '1', name: 'Pizza', icon: '🍕'),
    Category(id: '2', name: 'Burger', icon: '🍔'),
    Category(id: '3', name: 'Pasta', icon: '🍝'),
    Category(id: '4', name: 'Salad', icon: '🥗'),
    Category(id: '5', name: 'Dessert', icon: '🍰'),
    Category(id: '6', name: 'Drinks', icon: '🥤'),
  ];

  final List<Food> _foods = [
    Food(
      id: '1',
      name: 'Margherita Pizza',
      description: 'Classic pizza with tomato sauce and mozzarella',
      price: 12.99,
      imageUrl: 'assets/images/pizza1.jpg',
      categoryId: '1',
      rating: 4.5,
      preparationTime: 20,
      tags: ['Vegetarian', 'Popular'],
    ),
    Food(
      id: '2',
      name: 'Cheeseburger',
      description: 'Juicy beef patty with cheese and vegetables',
      price: 9.99,
      imageUrl: 'assets/images/barger.jpg',
      categoryId: '2',
      rating: 4.3,
      preparationTime: 15,
      tags: ['Popular'],
    ),
    Food(
      id: '3',
      name: 'Spaghetti Carbonara',
      description: 'Pasta with creamy sauce and bacon',
      price: 11.99,
      imageUrl: 'assets/images/pasta.jpg',
      categoryId: '3',
      rating: 4.7,
      preparationTime: 25,
      tags: ['Creamy'],
    ),
    Food(
      id: '4',
      name: 'Caesar Salad',
      description: 'Fresh salad with Caesar dressing and croutons',
      price: 8.99,
      imageUrl: 'assets/images/salad.jpg',
      categoryId: '4',
      rating: 4.2,
      preparationTime: 10,
      tags: ['Healthy', 'Vegetarian'],
    ),
    Food(
      id: '5',
      name: 'Chocolate Cake',
      description: 'Rich chocolate cake with chocolate frosting',
      price: 6.99,
      imageUrl: 'assets/images/cake.jpg',
      categoryId: '5',
      rating: 4.8,
      preparationTime: 5,
      tags: ['Sweet', 'Popular'],
    ),
  ];

  Future<List<Category>> getCategories() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return _categories;
  }

  Future<List<Food>> getFoods({String? categoryId}) async {
    await Future.delayed(const Duration(milliseconds: 500));
    if (categoryId != null) {
      return _foods.where((food) => food.categoryId == categoryId).toList();
    }
    return _foods;
  }

  Future<Food?> getFoodById(String id) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _foods.firstWhere((food) => food.id == id);
  }

  Future<List<Food>> searchFoods(String query) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return _foods
        .where(
          (food) =>
              food.name.toLowerCase().contains(query.toLowerCase()) ||
              food.description.toLowerCase().contains(query.toLowerCase()) ||
              food.tags.any(
                (tag) => tag.toLowerCase().contains(query.toLowerCase()),
              ),
        )
        .toList();
  }

  Future<void> addFood(Food food) async {
    await Future.delayed(const Duration(seconds: 1));
    _foods.add(food);
  }

  Future<void> updateFood(Food updatedFood) async {
    await Future.delayed(const Duration(seconds: 1));
    final index = _foods.indexWhere((food) => food.id == updatedFood.id);
    if (index != -1) {
      _foods[index] = updatedFood;
    }
  }

  Future<void> deleteFood(String id) async {
    await Future.delayed(const Duration(seconds: 1));
    _foods.removeWhere((food) => food.id == id);
  }
}
