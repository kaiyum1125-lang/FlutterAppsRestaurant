import 'dart:convert';
import 'package:restaurant_app/src/models/user_model.dart';
import 'package:shared_preferences/shared_preferences.dart';


class AuthService {
  static const String _userKey = 'current_user';
  static const String _tokenKey = 'auth_token';

  Future<User?> login(String email, String password) async {
    // Simulate API call
    await Future.delayed(const Duration(seconds: 1));

    // Mock users for demo
    final users = [
      User(
        id: '1',
        email: 'admin@example.com',
        name: 'Admin User',
        role: UserRole.admin,
      ),
      User(
        id: '2',
        email: 'staff@example.com',
        name: 'Kitchen Staff',
        role: UserRole.staff,
      ),
      User(
        id: '3',
        email: 'customer@example.com',
        name: 'Joshim uddin',
        role: UserRole.customer,
      ),
    ];

    final user = users.firstWhere(
      (u) => u.email == email,
      orElse: () => throw Exception('Invalid credentials'),
    );

    // Mock password check (in real app, this would be server-side)
    if (password != 'password123') {
      throw Exception('Invalid credentials');
    }

    await saveUser(user);
    await saveToken('mock_token_${user.id}');
    return user;
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_userKey);
    await prefs.remove(_tokenKey);
  }

  Future<void> saveUser(User user) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_userKey, json.encode(user.toJson()));
  }

  Future<User?> getCurrentUser() async {
    final prefs = await SharedPreferences.getInstance();
    final userJson = prefs.getString(_userKey);
    if (userJson != null) {
      return User.fromJson(json.decode(userJson));
    }
    return null;
  }

  Future<void> saveToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_tokenKey, token);
  }

  Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_tokenKey);
  }

  Future<bool> isLoggedIn() async {
    final user = await getCurrentUser();
    final token = await getToken();
    return user != null && token != null;
  }
}