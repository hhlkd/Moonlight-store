// lib/models/product_manager.dart

class ProductManager {
  final String id;
  final String name;
  final String role;
  final String? image;
  final String? email;
  final String? phone;
  final String? bio;

  ProductManager({
    required this.id,
    required this.name,
    required this.role,
    this.image,
    this.email,
    this.phone,
    this.bio,
  });

  factory ProductManager.fromJson(Map<String, dynamic> json) {
    return ProductManager(
      id: json['id'] as String,
      name: json['name'] as String,
      role: json['role'] as String,
      image: json['image'] as String?,
      email: json['email'] as String?,
      phone: json['phone'] as String?,
      bio: json['bio'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'role': role,
    'image': image,
    'email': email,
    'phone': phone,
    'bio': bio,
  };
}
