import 'package:flutter/services.dart';
import 'dart:convert';
import 'package:moonlight_store/Data/products.dart';

class LocalProductService {
  static Future<List<Products>> loadProducts() async {
    try {
      final jsonString = await rootBundle.loadString(
        'assets/data/products.json',
      );
      final List<dynamic> jsonData = json.decode(jsonString);
      return jsonData.map((json) => Products.fromJson(json)).toList();
    } catch (e) {
      throw Exception('Failed to load local products: $e');
    }
  }

  static Future<List<Products>> getProductsByCategory(String category) async {
    final allProducts = await loadProducts();
    if (category == 'All') return allProducts;
    return allProducts
        .where((product) => product.category == category)
        .toList();
  }
}
