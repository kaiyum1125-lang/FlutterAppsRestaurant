import 'dart:convert';
import 'dart:io';
import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  static const String _cartKey = 'cart_items';

  // For images/files, in real app you'd use firebase_storage or similar
  Future<String?> uploadImage(File image) async {
    // Mock upload
    await Future.delayed(const Duration(seconds: 2));
    return 'https://example.com/image.jpg';
  }

  // Cart persistence
  Future<void> saveCartItems(List<Map<String, dynamic>> items) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_cartKey, json.encode(items));
  }

  Future<List<Map<String, dynamic>>> getCartItems() async {
    final prefs = await SharedPreferences.getInstance();
    final itemsJson = prefs.getString(_cartKey);
    if (itemsJson != null) {
      return List<Map<String, dynamic>>.from(json.decode(itemsJson));
    }
    return [];
  }

  Future<void> clearCart() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_cartKey);
  }
}