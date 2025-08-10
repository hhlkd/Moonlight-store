import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:moonlight_store/models/CartItem.dart';
import 'package:moonlight_store/provider/CartProvider.dart';
import 'package:moonlight_store/screens/Cart_screen/Checkout.dart';
import 'package:provider/provider.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  final TextEditingController _promoCodeController = TextEditingController();

  @override
  void dispose() {
    _promoCodeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<CartProvider>(
      builder: (context, cartProvider, child) {
        final cartItems = cartProvider.items;
        final subtotal = cartProvider.subtotal;
        const deliveryFee = 25.0;
        const discount = 35.0;
        final total = subtotal + deliveryFee - discount;

        return Scaffold(
          appBar: AppBar(
            title: Text(
              'My Cart',
              style: GoogleFonts.museoModerno(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            centerTitle: true,
            actions: [
              if (cartItems.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(right: 16.0),
                  child: Center(
                    child: Badge(
                      label: Text(cartItems.length.toString()),
                      child: const Icon(Icons.shopping_cart),
                    ),
                  ),
                ),
            ],
          ),
          body: Column(
            children: [
              Expanded(
                child:
                    cartItems.isEmpty
                        ? _buildEmptyCart()
                        : ListView.builder(
                          itemCount: cartItems.length,
                          itemBuilder: (context, index) {
                            final item = cartItems[index];
                            return _buildCartItem(context, cartProvider, item);
                          },
                        ),
              ),
              if (cartItems.isNotEmpty) ...[
                _buildPromoCodeSection(),
                _buildTotalSection(subtotal, deliveryFee, discount, total),
                _buildCheckoutButton(context, cartProvider),
              ],
            ],
          ),
        );
      },
    );
  }

  Widget _buildEmptyCart() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.shopping_cart_outlined, size: 64, color: Colors.grey[400]),
          const SizedBox(height: 16),
          Text(
            'Your cart is empty',
            style: GoogleFonts.museoModerno(fontSize: 18, color: Colors.grey),
          ),
          const SizedBox(height: 8),
          TextButton(
            onPressed: () {
              Navigator.pushNamed(context, '/Home');
            },
            child: Text(
              'Continue Shopping',
              style: GoogleFonts.museoModerno(
                color: Colors.deepPurple,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCartItem(
    BuildContext context,
    CartProvider cart,
    CartItem item,
  ) {
    // Debug print to check image URLs
    if (item.product.images.isNotEmpty) {
      debugPrint('Product image URL: ${item.product.images.first.url}');
    }

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Product Image - Fixed version
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Container(
                width: 80,
                height: 80,
                color: Colors.grey[200],
                child:
                    item.product.images.isNotEmpty
                        ? _buildProductImage(item.product.images.first.url)
                        : Icon(
                          Icons.image_not_supported,
                          color: Colors.grey[400],
                          size: 40,
                        ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          item.product.title,
                          style: GoogleFonts.museoModerno(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close, size: 20),
                        onPressed:
                            () => cart.removeItem(
                              item.product.id,
                              size: item.selectedSize,
                              color: item.selectedColor,
                            ),
                      ),
                    ],
                  ),
                  Text(
                    item.product.category,
                    style: GoogleFonts.museoModerno(
                      fontSize: 14,
                      color: Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '\$${(item.product.discountedPrice > 0 ? item.product.discountedPrice : item.product.price).toStringAsFixed(2)}',
                        style: GoogleFonts.museoModerno(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.deepPurple,
                        ),
                      ),
                      Row(
                        children: [
                          IconButton(
                            icon: const Icon(Icons.remove_circle_outline),
                            color: Colors.grey,
                            onPressed: () {
                              if (item.quantity > 1) {
                                cart.updateQuantity(
                                  item.product.id,
                                  item.quantity - 1,
                                  size: item.selectedSize,
                                  color: item.selectedColor,
                                );
                              } else {
                                cart.removeItem(
                                  item.product.id,
                                  size: item.selectedSize,
                                  color: item.selectedColor,
                                );
                              }
                            },
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.grey[300]!),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              item.quantity.toString(),
                              style: GoogleFonts.museoModerno(fontSize: 16),
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.add_circle_outline),
                            color: Colors.grey,
                            onPressed:
                                () => cart.updateQuantity(
                                  item.product.id,
                                  item.quantity + 1,
                                  size: item.selectedSize,
                                  color: item.selectedColor,
                                ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  if (item.selectedSize.isNotEmpty ||
                      item.selectedColor.isNotEmpty) ...[
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      children: [
                        if (item.selectedSize.isNotEmpty)
                          Chip(
                            label: Text(
                              'Size: ${item.selectedSize}',
                              style: GoogleFonts.museoModerno(fontSize: 12),
                            ),
                            backgroundColor: Colors.grey[100],
                          ),
                        if (item.selectedColor.isNotEmpty)
                          Chip(
                            label: Text(
                              'Color: ${item.selectedColor}',
                              style: GoogleFonts.museoModerno(fontSize: 12),
                            ),
                            backgroundColor: Colors.grey[100],
                          ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProductImage(String imageUrl) {
    try {
      if (imageUrl.startsWith('http')) {
        return CachedNetworkImage(
          imageUrl: imageUrl,
          width: 80,
          height: 80,
          fit: BoxFit.cover,
          placeholder:
              (context, url) => Center(
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.deepPurple),
                ),
              ),
          errorWidget: (context, url, error) => _buildImageErrorWidget(),
        );
      } else if (imageUrl.startsWith('assets')) {
        return Image.asset(
          imageUrl,
          width: 80,
          height: 80,
          fit: BoxFit.cover,
          errorBuilder:
              (context, error, stackTrace) => _buildImageErrorWidget(),
        );
      } else {
        return _buildImageErrorWidget();
      }
    } catch (e) {
      debugPrint('Image loading error: $e');
      return _buildImageErrorWidget();
    }
  }

  Widget _buildImageErrorWidget() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.error_outline, color: Colors.red, size: 24),
        const SizedBox(height: 4),
        Text(
          'Image\nnot available',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 10),
        ),
      ],
    );
  }

  Widget _buildPromoCodeSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _promoCodeController,
              decoration: InputDecoration(
                hintText: 'Enter promo code',
                hintStyle: GoogleFonts.museoModerno(),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(color: Colors.grey),
                ),
                contentPadding: const EdgeInsets.symmetric(horizontal: 16),
              ),
            ),
          ),
          const SizedBox(width: 8),
          ElevatedButton(
            onPressed: () {
              if (_promoCodeController.text.isNotEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      'Promo code ${_promoCodeController.text} applied',
                      style: GoogleFonts.museoModerno(),
                    ),
                  ),
                );
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.deepPurple,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            ),
            child: Text(
              'Apply',
              style: GoogleFonts.museoModerno(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTotalSection(
    double subtotal,
    double deliveryFee,
    double discount,
    double total,
  ) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _buildTotalRow('Subtotal', subtotal),
            _buildTotalRow('Delivery Fee', deliveryFee),
            _buildTotalRow('Discount', -discount, isDiscount: true),
            const Divider(thickness: 1),
            _buildTotalRow('Total', total, isTotal: true),
          ],
        ),
      ),
    );
  }

  Widget _buildTotalRow(
    String label,
    double value, {
    bool isDiscount = false,
    bool isTotal = false,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: GoogleFonts.museoModerno(
              fontSize: isTotal ? 18 : 16,
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
              color: isTotal ? Colors.black : Colors.grey[700],
            ),
          ),
          Text(
            '${isDiscount && value > 0 ? '-' : ''}\$${value.toStringAsFixed(2)}',
            style: GoogleFonts.museoModerno(
              fontSize: isTotal ? 18 : 16,
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
              color:
                  isDiscount
                      ? Colors.green
                      : (isTotal ? Colors.deepPurple : Colors.black),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCheckoutButton(BuildContext context, CartProvider cart) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: ElevatedButton(
        onPressed:
            cart.isEmpty
                ? null
                : () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const CheckoutScreen(),
                    ),
                  );
                },
        style: ElevatedButton.styleFrom(
          backgroundColor: cart.isEmpty ? Colors.grey[400] : Colors.deepPurple,
          disabledBackgroundColor: Colors.grey[400],
          minimumSize: const Size(double.infinity, 50),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: Text(
          'Checkout \$${(cart.subtotal + 25.0 - 35.0).toStringAsFixed(2)}',
          style: GoogleFonts.museoModerno(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
