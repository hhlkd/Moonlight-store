import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:moonlight_store/Data/products.dart';
import 'package:moonlight_store/models/CartItem.dart';
import 'package:moonlight_store/provider/CartProvider.dart';
import 'package:moonlight_store/screens/Chat_Screen/Message_screen.dart';
import 'package:provider/provider.dart';

class DetailScreen extends StatefulWidget {
  final Products product;

  const DetailScreen({super.key, required this.product});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  String? _selectedSize;
  String? _selectedColor;
  int _selectedImageIndex = 0;

  @override
  Widget build(BuildContext context) {
    final hasDiscount =
        widget.product.discountPercent != null &&
        widget.product.discountPercent!.isNotEmpty;
    final currentPrice =
        hasDiscount ? widget.product.discountedPrice : widget.product.price;

    // Get available colors from product images
    final availableColors =
        widget.product.images.map((img) => img.color).toList();
    // Use product.sizes if available, otherwise default sizes
    final availableSizes =
        widget.product.sizes.isNotEmpty
            ? widget.product.sizes
            : ['S', 'M', 'L', 'XL', 'XXL'];

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Product Detail',
          style: GoogleFonts.museoModerno(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Image.asset('assets/icons/heart.png', height: 20, width: 20),
            onPressed: () => Navigator.pushNamed(context, '/Wishlist'),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Main product image
            _buildImageView(
              widget.product.images.isNotEmpty
                  ? widget.product.images[_selectedImageIndex].url
                  : '',
            ),

            // Thumbnail images
            if (widget.product.images.length > 1)
              SizedBox(
                height: 80,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: widget.product.images.length,
                  itemBuilder: (context, index) {
                    return GestureDetector(
                      onTap: () => setState(() => _selectedImageIndex = index),
                      child: Container(
                        width: 80,
                        margin: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          border: Border.all(
                            color:
                                _selectedImageIndex == index
                                    ? Colors.blue
                                    : Colors.transparent,
                            width: 2,
                          ),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: _buildThumbnail(
                          widget.product.images[index].url,
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                    );
                  },
                ),
              ),

            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Category and rating
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        widget.product.category,
                        style: GoogleFonts.museoModerno(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.grey[600],
                        ),
                      ),
                      GestureDetector(
                        onTap: () => Navigator.pushNamed(context, '/Review'),
                        child: Row(
                          children: [
                            Image.asset(
                              'assets/icons/star.png',
                              height: 16,
                              width: 16,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              widget.product.rating.toStringAsFixed(1),
                              style: GoogleFonts.museoModerno(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.grey[600],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),

                  Text(
                    widget.product.title,
                    style: GoogleFonts.museoModerno(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Price information
                  Row(
                    children: [
                      Text(
                        '\$${currentPrice.toStringAsFixed(2)}',
                        style: GoogleFonts.museoModerno(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.deepPurple,
                        ),
                      ),
                      if (hasDiscount) ...[
                        const SizedBox(width: 8),
                        Text(
                          '\$${widget.product.price.toStringAsFixed(2)}',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey[600],
                            decoration: TextDecoration.lineThrough,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.red[50],
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            '${widget.product.discountPercent}% OFF',
                            style: const TextStyle(
                              color: Colors.red,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Seller information
                  const Text(
                    'Seller',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    // get the data from ManagerService
                    children: [
                      const CircleAvatar(
                        radius: 20,
                        backgroundImage: AssetImage(
                          'assets/images/manager/manager1.jpg',
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Jenny Doe',
                              style: GoogleFonts.museoModerno(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              'Manager',
                              style: GoogleFonts.museoModerno(
                                fontSize: 14,
                                color: Colors.grey[600],
                                height: 1.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                      // In your DetailScreen where you have the chat icon button:
                      IconButton(
                        icon: Image.asset(
                          'assets/icons/chat.png',
                          height: 20,
                          width: 20,
                        ),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder:
                                  (context) => MessageScreen(
                                    managerId:
                                        widget.product.manager?.id ??
                                        '', // Provide a default empty string if null
                                    managerName: widget.product.manager?.name,
                                    managerPhone:
                                        widget
                                            .product
                                            .manager
                                            ?.phone, // Add phone if available
                                    managerImage:
                                        widget.product.manager?.image ??
                                        'assets/images/manager/manager1.jpg', // Provide a default image
                                  ),
                            ),
                          );
                        },
                      ),
                      IconButton(
                        icon: Image.asset(
                          'assets/icons/phone-call.png',
                          height: 20,
                          width: 20,
                        ),
                        onPressed: () {
                          // get data from manger service phone number to direct  call
                          Navigator.pushNamed(
                            context,
                            '/Call',
                            arguments: widget.product.manager?.id,
                          );
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // Product details
                  const Text(
                    'Product Details',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    widget.product.description,
                    style: GoogleFonts.museoModerno(
                      fontSize: 14,
                      color: Colors.grey[600],
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Size selection
                  Text(
                    'Select Size',
                    style: GoogleFonts.museoModerno(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children:
                        availableSizes.map((size) {
                          return ChoiceChip(
                            label: Text(size),
                            selected: _selectedSize == size,
                            onSelected:
                                (selected) => setState(() {
                                  _selectedSize = selected ? size : null;
                                }),
                            selectedColor: Colors.blue[100],
                            labelStyle: TextStyle(
                              color:
                                  _selectedSize == size
                                      ? Colors.blue
                                      : Colors.black,
                              fontWeight:
                                  _selectedSize == size
                                      ? FontWeight.bold
                                      : FontWeight.normal,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                              side: BorderSide(
                                color:
                                    _selectedSize == size
                                        ? Colors.blue
                                        : Colors.grey,
                              ),
                            ),
                          );
                        }).toList(),
                  ),
                  const SizedBox(height: 16),

                  // Color selection
                  Text(
                    'Select Color',
                    style: GoogleFonts.museoModerno(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children:
                        availableColors.map((color) {
                          return ChoiceChip(
                            label: Text(color),
                            selected: _selectedColor == color,
                            onSelected:
                                (selected) => setState(() {
                                  _selectedColor = selected ? color : null;
                                }),
                            selectedColor: Colors.blue[100],
                            labelStyle: TextStyle(
                              color:
                                  _selectedColor == color
                                      ? Colors.blue
                                      : Colors.black,
                            ),
                          );
                        }).toList(),
                  ),
                  const SizedBox(height: 32),

                  // Add to cart button
                  ElevatedButton(
                    onPressed:
                        _selectedSize == null || _selectedColor == null
                            ? null
                            : () {
                              try {
                                // Find image matching selected color
                                // ignore: unused_local_variable
                                final matchingImage = widget.product.images
                                    .firstWhere(
                                      (image) =>
                                          image.color.toLowerCase() ==
                                          _selectedColor!.toLowerCase(),
                                      orElse: () => widget.product.images.first,
                                    );

                                // Create cart item
                                final cartItem = CartItem(
                                  product: widget.product,
                                  selectedSize: _selectedSize!,
                                  selectedColor: _selectedColor!,
                                );

                                // Add to cart
                                Provider.of<CartProvider>(
                                  context,
                                  listen: false,
                                ).addItem(cartItem);

                                // Show success message
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      'Added ${widget.product.title} to cart',
                                    ),
                                    duration: Duration(seconds: 2),
                                  ),
                                );
                              } catch (e) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text('Error: ${e.toString()}'),
                                    backgroundColor: Colors.red,
                                  ),
                                );
                              }
                            },
                    style: ElevatedButton.styleFrom(
                      backgroundColor:
                          _selectedSize == null || _selectedColor == null
                              ? Colors.grey
                              : Colors.deepPurple,
                      minimumSize: Size(double.infinity, 50),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          'assets/icons/shopping-bag.png',
                          height: 20,
                          width: 20,
                          color: Colors.white,
                        ),
                        SizedBox(width: 8),
                        Text(
                          'Add to Cart',
                          style: GoogleFonts.museoModerno(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImageView(String path) {
    if (path.startsWith('http') || path.startsWith('assets')) {
      try {
        return path.startsWith('http')
            ? Image.network(
              path,
              height: 300,
              width: double.infinity,
              fit: BoxFit.contain,
              errorBuilder: (_, __, ___) => _fallbackImage(),
            )
            : Image.asset(
              path,
              height: 300,
              width: double.infinity,
              fit: BoxFit.contain,
              errorBuilder: (_, __, ___) => _fallbackImage(),
            );
      } catch (e) {
        return _fallbackImage();
      }
    }
    return _fallbackImage();
  }

  Widget _buildThumbnail(String path, {required BorderRadius borderRadius}) {
    return ClipRRect(borderRadius: borderRadius, child: _buildImageView(path));
  }

  Widget _fallbackImage() {
    return Container(
      height: 300,
      color: Colors.grey[200],
      alignment: Alignment.center,
      child: Icon(Icons.broken_image, color: Colors.grey, size: 50),
    );
  }
}
