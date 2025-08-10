import 'package:moonlight_store/models/product_manager.dart';

class Products {
  final int id;
  final String title;
  final String description;
  final double price;
  final List<ProductImage> images;
  final String? discountPercent;
  final double discountedPrice;
  final String category;
  final String brand;
  final List<String> sizes;
  final ProductManager? manager;
  double rating;
  bool isFavorite;

  Products({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.images,
    required this.discountPercent,
    required this.discountedPrice,
    required this.category,
    required this.brand,
    required this.sizes,
    this.manager,
    this.rating = 0.0,
    this.isFavorite = false,
  });

  String get mainImage => images.isNotEmpty ? images.first.url : '';

  List<String> get availableColors => images.map((e) => e.color).toList();

  factory Products.fromJson(Map<String, dynamic> json) {
    return Products(
      id: json['id'] as int,
      title: json['title'] as String,
      description: json['description'] as String,
      price: (json['price'] as num).toDouble(),
      images:
          (json['images'] as List<dynamic>)
              .map((imageJson) => ProductImage.fromJson(imageJson))
              .toList(),
      discountPercent: json['discountPercent']?.toString(),
      discountedPrice: (json['discountedPrice'] as num).toDouble(),
      category:
          (json['category'] as String)
              .trim()
              .toLowerCase(), // Critical fix here
      brand: json['brand'] as String,
      sizes: List<String>.from(json['sizes']),
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      isFavorite: json['isFavorite'] as bool? ?? false,
      manager:
          json['manager'] != null
              ? ProductManager.fromJson(json['manager'] as Map<String, dynamic>)
              : null,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'description': description,
    'price': price,
    'images': images.map((image) => image.toJson()).toList(),
    'discountPercent': discountPercent,
    'discountedPrice': discountedPrice,
    'category': category,
    'brand': brand,
    'sizes': sizes,
    'rating': rating,
    'isFavorite': isFavorite,
  };
}

class ProductImage {
  final String color;
  final String url;

  ProductImage({required this.color, required this.url});

  factory ProductImage.fromJson(Map<String, dynamic> json) {
    return ProductImage(
      color: json['color'] as String,
      url: json['url'] as String,
    );
  }

  Map<String, dynamic> toJson() => {'color': color, 'url': url};
}
