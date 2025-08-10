// lib/services/product_service.dart
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:moonlight_store/Data/products.dart';
// import '../models/product_model.dart'; // Assuming your Products class is here

class ProductService {
  static Future<List<Products>> loadProducts() async {
    try {
      final String response = await rootBundle.loadString(
        'assets/products.json',
      );
      final data = await json.decode(response);

      return (data['products'] as List)
          .map((product) => Products.fromJson(product))
          .toList();
    } catch (e) {
      debugPrint('Error loading products: $e');
      return [];
    }
  }

  static Future<List<Products>> getWishlistProducts() async {
    final products = await loadProducts();
    return products.where((product) => product.isFavorite).toList();
  }

  static Future<void> toggleFavoriteStatus(int productId) async {
    // Implement your favorite toggling logic here
    // This might involve updating local state or making an API call
  }
}
