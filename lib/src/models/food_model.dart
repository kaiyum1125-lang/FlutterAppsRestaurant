class Food {
  final String id;
  final String name;
  final String description;
  final double price;
  final String imageUrl;
  final String categoryId;
  final bool isAvailable;
  final double rating;
  final int preparationTime; // in minutes
  final List<String> tags;
  final DateTime createdAt;

  Food({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
    required this.categoryId,
    this.isAvailable = true,
    this.rating = 0.0,
    this.preparationTime = 15,
    this.tags = const [],
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory Food.fromJson(Map<String, dynamic> json) {
    return Food(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      price: (json['price'] ?? 0).toDouble(),
      imageUrl: json['imageUrl'] ?? '',
      categoryId: json['categoryId'] ?? '',
      isAvailable: json['isAvailable'] ?? true,
      rating: (json['rating'] ?? 0).toDouble(),
      preparationTime: json['preparationTime'] ?? 15,
      tags: List<String>.from(json['tags'] ?? []),
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'])
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'price': price,
      'imageUrl': imageUrl,
      'categoryId': categoryId,
      'isAvailable': isAvailable,
      'rating': rating,
      'preparationTime': preparationTime,
      'tags': tags,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}

class CartItem {
  final Food food;
  int quantity;
  String? specialInstructions;

  CartItem({
    required this.food,
    this.quantity = 1,
    this.specialInstructions,
  });

  double get totalPrice => food.price * quantity;
}