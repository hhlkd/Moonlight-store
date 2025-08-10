import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:moonlight_store/models/CartItem.dart';
import 'package:moonlight_store/provider/CartProvider.dart';
import 'package:moonlight_store/screens/Payments/Payment_methods.dart';
import 'package:provider/provider.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  String _selectedShipping = 'economy'; // Track selected shipping option

  @override
  Widget build(BuildContext context) {
    final cartProvider = Provider.of<CartProvider>(context);
    final cartItems = cartProvider.items;
    const deliveryFee = 25.0;
    const discount = 35.0;
    final total = cartProvider.subtotal + deliveryFee - discount;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Checkout',
          style: GoogleFonts.museoModerno(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.black,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Shipping Address Section
            _buildSectionHeader('Shipping Address'),
            _buildAddressCard(),
            const SizedBox(height: 24),

            // Shipping Type Section
            _buildSectionHeader('Shipping Type'),
            _buildShippingOptions(),
            const SizedBox(height: 24),

            // Order List Section
            _buildSectionHeader('Order List (${cartItems.length})'),
            _buildOrderList(cartItems),
            const SizedBox(height: 24),

            // Payment Button
            _buildPaymentButton(total),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Text(
        title,
        style: GoogleFonts.museoModerno(
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildAddressCard() {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: Colors.grey.shade300, width: 1),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.home_outlined, size: 20),
                const SizedBox(width: 8),
                Text(
                  'Home',
                  style: GoogleFonts.museoModerno(fontWeight: FontWeight.bold),
                ),
                const Spacer(),
                TextButton(
                  onPressed: () {},
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.zero,
                    minimumSize: const Size(50, 30),
                  ),
                  child: Text(
                    'CHANGE',
                    style: GoogleFonts.museoModerno(
                      color: Colors.deepPurple,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.only(left: 28.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '1901 Thornridge Cir. Shiloh, Hawaii 81063',
                    style: GoogleFonts.museoModerno(),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Phone: +1 234 567 8900',
                    style: GoogleFonts.museoModerno(),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildShippingOptions() {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: Colors.grey.shade300, width: 1),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            _buildShippingOption(
              value: 'economy',
              title: 'Economy',
              description: 'Estimated Arrival 25 September 2023',
              price: '\$5.99',
            ),
            const Divider(height: 24),
            _buildShippingOption(
              value: 'express',
              title: 'Express',
              description: 'Estimated Arrival 18 September 2023',
              price: '\$12.99',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildShippingOption({
    required String value,
    required String title,
    required String description,
    required String price,
  }) {
    return InkWell(
      onTap: () => setState(() => _selectedShipping = value),
      child: Row(
        children: [
          Radio<String>(
            value: value,
            groupValue: _selectedShipping,
            onChanged: (value) => setState(() => _selectedShipping = value!),
            activeColor: Colors.deepPurple,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      title,
                      style: GoogleFonts.museoModerno(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      price,
                      style: GoogleFonts.museoModerno(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: GoogleFonts.museoModerno(
                    color: Colors.grey[600],
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOrderList(List<CartItem> items) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: Colors.grey.shade300, width: 1),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            ...items.map(
              (item) => Padding(
                padding: const EdgeInsets.only(bottom: 16.0),
                child: _buildOrderListItem(item),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOrderListItem(CartItem item) {
    // Debug print to verify image URLs
    if (item.product.images.isNotEmpty) {
      debugPrint('Product Image URL: ${item.product.images.first.url}');
    }

    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Product Image Container - Fixed
            Container(
              width: 80, // Increased size for better visibility
              height: 80,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: Colors.grey[200],
                border: Border.all(color: Colors.grey.shade300),
              ),
              child:
                  item.product.images.isNotEmpty
                      ? ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: _buildProductImage(
                          item.product.images.first.url,
                        ),
                      )
                      : Center(
                        child: Icon(
                          Icons.image_not_supported,
                          color: Colors.grey[400],
                          size: 30,
                        ),
                      ),
            ),
            const SizedBox(width: 12),

            // Product Details
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.product.title,
                    style: GoogleFonts.museoModerno(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '\$${(item.product.discountedPrice > 0 ? item.product.discountedPrice : item.product.price).toStringAsFixed(2)}',
                    style: GoogleFonts.museoModerno(
                      color: Colors.deepPurple,
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    item.product.category,
                    style: GoogleFonts.museoModerno(
                      color: Colors.grey[600],
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    children: [
                      if (item.selectedSize.isNotEmpty)
                        Text(
                          'Size: ${item.selectedSize}',
                          style: GoogleFonts.museoModerno(
                            fontSize: 12,
                            color: Colors.grey[600],
                          ),
                        ),
                      if (item.selectedColor.isNotEmpty)
                        Text(
                          'Color: ${item.selectedColor}',
                          style: GoogleFonts.museoModerno(
                            fontSize: 12,
                            color: Colors.grey[600],
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
        const Divider(height: 24),
      ],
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
    return Container(
      color: Colors.grey[200],
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.error_outline, color: Colors.red, size: 24),
            const SizedBox(height: 4),
            Text(
              'Image\nnot available',
              textAlign: TextAlign.center,
              style: GoogleFonts.museoModerno(fontSize: 10),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPaymentButton(double total) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () {
          // Navigate to payment methods screen
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const PaymentMethods()),
          );
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.deepPurple,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 0,
        ),
        child: Text(
          'Continue to Payment \$${total.toStringAsFixed(2)}',
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
