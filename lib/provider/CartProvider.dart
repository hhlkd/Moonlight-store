import 'package:flutter/material.dart';
import 'package:moonlight_store/models/CartItem.dart';

class CartProvider extends ChangeNotifier {
  final List<CartItem> _items = [];

  List<CartItem> get items => List.unmodifiable(_items);
  int get itemCount => _items.length;
  bool get isEmpty => _items.isEmpty;
  bool get isNotEmpty => _items.isNotEmpty;

  double get subtotal => _items.fold(0, (sum, item) => sum + item.totalPrice);

  double get totalSavings {
    return _items.fold(0, (sum, item) {
      if (item.product.discountedPrice > 0) {
        return sum +
            ((item.product.price - item.product.discountedPrice) *
                item.quantity);
      }
      return sum;
    });
  }

  void addItem(CartItem newItem) {
    final existingIndex = _items.indexWhere((item) => item == newItem);

    if (existingIndex >= 0) {
      _items[existingIndex].quantity += newItem.quantity;
    } else {
      _items.add(newItem);
    }
    notifyListeners();
  }

  void removeItem(
    int productId, {
    required String size,
    required String color,
  }) {
    _items.removeWhere(
      (item) =>
          item.product.id == productId &&
          item.selectedSize == size &&
          item.selectedColor == color,
    );
    notifyListeners();
  }

  void updateQuantity(
    int productId,
    int newQuantity, {
    required String size,
    required String color,
  }) {
    final index = _items.indexWhere(
      (item) =>
          item.product.id == productId &&
          item.selectedSize == size &&
          item.selectedColor == color,
    );

    if (index >= 0) {
      if (newQuantity > 0) {
        _items[index].quantity = newQuantity;
      } else {
        _items.removeAt(index);
      }
      notifyListeners();
    }
  }

  void clearCart() {
    _items.clear();
    notifyListeners();
  }

  bool isProductInCart(
    int productId, {
    required String size,
    required String color,
  }) {
    return _items.any(
      (item) =>
          item.product.id == productId &&
          item.selectedSize == size &&
          item.selectedColor == color,
    );
  }

  int getProductQuantity(
    int productId, {
    required String size,
    required String color,
  }) {
    try {
      return _items
          .firstWhere(
            (item) =>
                item.product.id == productId &&
                item.selectedSize == size &&
                item.selectedColor == color,
          )
          .quantity;
    } catch (e) {
      return 0;
    }
  }
}
