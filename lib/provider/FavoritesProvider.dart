import 'package:flutter/material.dart';
import 'package:moonlight_store/Data/products.dart';

class FavoritesProvider with ChangeNotifier {
  final List<Products> _favoriteProducts = [];

  List<Products> get favoriteProducts => _favoriteProducts;

  bool isFavorite(Products product) {
    return _favoriteProducts.any((p) => p.id == product.id);
  }

  void toggleFavorite(Products product) {
    if (isFavorite(product)) {
      _favoriteProducts.removeWhere((p) => p.id == product.id);
    } else {
      _favoriteProducts.add(product);
    }
    notifyListeners();
  }
}
