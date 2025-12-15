// import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:restaurant_app/src/views/admin/add_food_screen.dart';
import 'package:restaurant_app/src/views/admin/dashboard_screen.dart';
import 'package:restaurant_app/src/views/admin/manage_orders_screen.dart';
import 'package:restaurant_app/src/views/auth/login_screen.dart';
import 'package:restaurant_app/src/views/customer/cart_screen.dart';
import 'package:restaurant_app/src/views/customer/home_screen.dart';
import 'package:restaurant_app/src/views/customer/menu_screen.dart';
import 'package:restaurant_app/src/views/staff/kitchen_orders_screen.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/login',
    routes: [
      GoRoute(
        path: '/login',
        name: 'login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/',
        name: 'home',
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: '/menu',
        name: 'menu',
        builder: (context, state) => const MenuScreen(),
      ),
      GoRoute(
        path: '/cart',
        name: 'cart',
        builder: (context, state) => const CartScreen(),
      ),
      GoRoute(
        path: '/admin/dashboard',
        name: 'admin_dashboard',
        builder: (context, state) => const DashboardScreen(),
      ),
      GoRoute(
        path: '/admin/add-food',
        name: 'add_food',
        builder: (context, state) => AddFoodScreen(),
      ),
      GoRoute(
        path: '/admin/manage-orders',
        name: 'manage_orders',
        builder: (context, state) => const ManageOrdersScreen(),
      ),
      GoRoute(
        path: '/staff/kitchen-orders',
        name: 'kitchen_orders',
        builder: (context, state) => const KitchenOrdersScreen(),
      ),
    ],
    redirect: (context, state) {
      // Add your authentication logic here
      return null;
    },
  );
}
