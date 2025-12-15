import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'package:restaurant_app/src/models/category_model.dart'
    as model; // <--- prefix added
import 'package:restaurant_app/src/models/food_model.dart';
import 'package:restaurant_app/src/services/food_service.dart';

class FoodProvider with ChangeNotifier {
  final FoodService _foodService = FoodService();

  List<model.Category> _categories = [];
  List<Food> _foods = [];
  List<Food> _filteredFoods = [];
  bool _isLoading = false;
  String? _selectedCategoryId;

  // GETTERS
  List<model.Category> get categories => _categories;
  List<Food> get foods => _filteredFoods.isEmpty ? _foods : _filteredFoods;
  bool get isLoading => _isLoading;
  String? get selectedCategoryId => _selectedCategoryId;

  // LOAD CATEGORIES - BEST PRACTICE
  Future<void> loadCategories() async {
    _isLoading = true;
    notifyListeners();

    try {
      _categories = await _foodService.getCategories();
    } catch (e) {
      debugPrint("Error loading categories: $e");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // LOAD FOODS - BEST PRACTICE
  Future<void> loadFoods({String? categoryId}) async {
    _isLoading = true;
    _selectedCategoryId = categoryId;
    notifyListeners();

    try {
      _foods = await _foodService.getFoods(categoryId: categoryId);
      _filteredFoods.clear(); // search reset
    } catch (e) {
      debugPrint("Error loading foods: $e");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // SEARCH FOODS (BEST VERSION)
  Future<void> searchFoods(String query) async {
    if (query.isEmpty) {
      _filteredFoods.clear();
    } else {
      _filteredFoods = await _foodService.searchFoods(query);
    }
    notifyListeners();
  }

  // ADD FOOD
  Future<void> addFood(Food food) async {
    _isLoading = true;
    notifyListeners();

    try {
      await _foodService.addFood(food);
      _foods.insert(0, food);
    } catch (e) {
      debugPrint("Error adding food: $e");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // UPDATE FOOD
  Future<void> updateFood(Food food) async {
    _isLoading = true;
    notifyListeners();

    try {
      await _foodService.updateFood(food);
      final index = _foods.indexWhere((f) => f.id == food.id);
      if (index != -1) {
        _foods[index] = food;
      }
    } catch (e) {
      debugPrint("Error updating food: $e");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // DELETE FOOD
  Future<void> deleteFood(String id) async {
    _isLoading = true;
    notifyListeners();

    try {
      await _foodService.deleteFood(id);
      _foods.removeWhere((food) => food.id == id);
    } catch (e) {
      debugPrint("Error deleting food: $e");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // CLEAR SEARCH
  void clearSearch() {
    _filteredFoods.clear();
    notifyListeners();
  }
}
