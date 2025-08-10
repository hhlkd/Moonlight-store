import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:moonlight_store/Data/products.dart';
import 'package:moonlight_store/provider/FavoritesProvider.dart';
import 'package:moonlight_store/screens/Detail_screen/detail_screen.dart';
import 'package:provider/provider.dart';

class ProductListingScreen extends StatefulWidget {
  final String categoryName;

  const ProductListingScreen({super.key, required this.categoryName});

  @override
  State<ProductListingScreen> createState() => _ProductListingScreenState();
}

class _ProductListingScreenState extends State<ProductListingScreen> {
  List<Products> products = [];
  bool isLoading = true;
  String errorMessage = '';

  @override
  void initState() {
    super.initState();
    _loadProducts();
  }

  Future<void> _loadProducts() async {
    try {
      final jsonString = await rootBundle.loadString(
        'assets/data/products.json',
      );
      final List<dynamic> jsonData = json.decode(jsonString);

      // Debug: Print all unique categories found
      final allCategories =
          jsonData.map((item) => item['category'].toString().trim()).toSet();
      debugPrint('Available categories in JSON: $allCategories');
      debugPrint('Searching for category: "${widget.categoryName.trim()}"');

      setState(() {
        products =
            jsonData.map((item) => Products.fromJson(item)).where((product) {
              final productCategory = product.category.trim();
              final targetCategory = widget.categoryName.trim();
              debugPrint('Comparing: "$productCategory" vs "$targetCategory"');
              return productCategory == targetCategory;
            }).toList();

        isLoading = false;

        if (products.isEmpty) {
          errorMessage = '''
No products found in "${widget.categoryName}" category.
Available categories: ${allCategories.join(', ')}
''';
        }
      });
    } catch (e) {
      setState(() {
        isLoading = false;
        errorMessage = 'Failed to load products: ${e.toString()}';
      });
    }
  }

  Widget _buildProductCard(Products product) {
    final hasDiscount =
        product.discountPercent != null &&
        num.tryParse(product.discountPercent!) != null &&
        num.parse(product.discountPercent!) > 0;
    final currentPrice = hasDiscount ? product.discountedPrice : product.price;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      child: Card(
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        child: InkWell(
          borderRadius: BorderRadius.circular(10),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => DetailScreen(product: product),
              ),
            );
          },
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 260),
            child: Stack(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Image Section
                    Stack(
                      children: [
                        ClipRRect(
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(10),
                          ),
                          child: SizedBox(
                            height: 120,
                            width: double.infinity,
                            child:
                                product.images.isNotEmpty
                                    ? Image.asset(
                                      product.images.first.url,
                                      fit: BoxFit.contain,
                                      errorBuilder:
                                          (context, error, stackTrace) =>
                                              Container(
                                                color: Colors.grey[200],
                                                child: const Icon(
                                                  Icons.broken_image,
                                                ),
                                              ),
                                    )
                                    : Container(
                                      color: Colors.grey[200],
                                      child: const Icon(
                                        Icons.image_not_supported,
                                      ),
                                    ),
                          ),
                        ),
                        Positioned(
                          top: 8,
                          right: 8,
                          child: GestureDetector(
                            onTap: () {
                              final favoritesProvider =
                                  Provider.of<FavoritesProvider>(
                                    context,
                                    listen: false,
                                  );
                              favoritesProvider.toggleFavorite(product);
                            },
                            child: Container(
                              padding: const EdgeInsets.all(4),
                              decoration: BoxDecoration(
                                color: const Color.fromARGB(
                                  255,
                                  235,
                                  232,
                                  232,
                                ).withOpacity(0.4),
                                shape: BoxShape.circle,
                              ),
                              child: Consumer<FavoritesProvider>(
                                builder: (context, favorites, child) {
                                  return Icon(
                                    favorites.isFavorite(product)
                                        ? Icons.favorite
                                        : Icons.favorite_border,
                                    color:
                                        favorites.isFavorite(product)
                                            ? Colors.red
                                            : const Color.fromARGB(
                                              255,
                                              247,
                                              57,
                                              57,
                                            ),
                                    size: 20,
                                  );
                                },
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    // Product Details
                    Padding(
                      padding: const EdgeInsets.all(10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          // Title and Rating
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Text(
                                  product.title,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 4,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.amber.withOpacity(0.2),
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const Icon(
                                      Icons.star,
                                      color: Colors.amber,
                                      size: 16,
                                    ),
                                    const SizedBox(width: 2),
                                    Text(
                                      product.rating.toStringAsFixed(1),
                                      style: const TextStyle(fontSize: 12),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          // Description
                          Text(
                            product.description,
                            style: TextStyle(
                              color: Colors.grey[600],
                              fontSize: 12,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 10),
                          // Price Information
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  if (hasDiscount)
                                    Text(
                                      '\$${product.price.toStringAsFixed(2)}',
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: Colors.grey[600],
                                        decoration: TextDecoration.lineThrough,
                                      ),
                                    ),
                                  Text(
                                    '\$${currentPrice.toStringAsFixed(2)}',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                      color:
                                          hasDiscount
                                              ? Colors.red
                                              : Colors.black,
                                    ),
                                  ),
                                ],
                              ),
                              if (hasDiscount)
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
                                    '${product.discountPercent}% off',
                                    style: const TextStyle(
                                      color: Colors.red,
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.categoryName,
          style: GoogleFonts.museoModerno(fontWeight: FontWeight.bold),
        ),
      ),
      body:
          isLoading
              ? const Center(child: CircularProgressIndicator())
              : errorMessage.isNotEmpty
              ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      errorMessage,
                      style: GoogleFonts.museoModerno(),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: _loadProducts,
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              )
              : GridView.builder(
                padding: const EdgeInsets.all(8),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.7,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                ),
                itemCount: products.length,
                itemBuilder: (context, index) {
                  return _buildProductCard(products[index]);
                },
              ),
    );
  }
}
