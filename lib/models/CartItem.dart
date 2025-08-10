import 'package:moonlight_store/Data/products.dart';

class CartItem {
  final Products product;
  final String selectedSize;
  final String selectedColor;
  int quantity;

  CartItem({
    required this.product,
    required this.selectedSize,
    required this.selectedColor,
    this.quantity = 1,
  });

  double get totalPrice =>
      (product.discountedPrice > 0 ? product.discountedPrice : product.price) *
      quantity;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is CartItem &&
        other.product.id == product.id &&
        other.selectedSize == selectedSize &&
        other.selectedColor == selectedColor;
  }

  @override
  int get hashCode =>
      product.id.hashCode ^ selectedSize.hashCode ^ selectedColor.hashCode;
}
