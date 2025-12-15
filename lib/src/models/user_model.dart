enum UserRole {
  customer,
  admin,
  staff,
}

class User {
  final String id;
  final String email;
  final String name;
  final String? phone;
  final UserRole role;
  final String? profileImage;
  final DateTime? createdAt;
  final bool isActive;

  User({
    required this.id,
    required this.email,
    required this.name,
    this.phone,
    required this.role,
    this.profileImage,
    this.createdAt,
    this.isActive = true,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] ?? '',
      email: json['email'] ?? '',
      name: json['name'] ?? '',
      phone: json['phone'],
      role: UserRole.values[json['role'] ?? 0],
      profileImage: json['profileImage'],
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'])
          : DateTime.now(),
      isActive: json['isActive'] ?? true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'name': name,
      'phone': phone,
      'role': role.index,
      'profileImage': profileImage,
      'createdAt': createdAt?.toIso8601String(),
      'isActive': isActive,
    };
  }

  bool get isAdmin => role == UserRole.admin;
  bool get isStaff => role == UserRole.staff;
  bool get isCustomer => role == UserRole.customer;
}