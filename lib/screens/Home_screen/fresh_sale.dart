import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:moonlight_store/Data/products.dart';
import 'package:moonlight_store/provider/FavoritesProvider.dart';
import 'package:moonlight_store/screens/Detail_screen/detail_screen.dart';
import 'package:moonlight_store/service/local_product_service.dart';
import 'package:provider/provider.dart';

class FreshSale extends StatefulWidget {
  const FreshSale({super.key});

  @override
  _FreshSaleState createState() => _FreshSaleState();
}

class _FreshSaleState extends State<FreshSale> {
  int selectedIndex = 0;
  final List<String> categories = [
    'All',
    'jackets',
    'shoes',
    'bags',
    'accessories',
    "men's clothing",
    "women's clothing",
  ];

  List<Products> products = [];
  bool isLoading = true;
  String errorMessage = '';
  Duration remainingTime = const Duration(hours: 12, minutes: 45);

  @override
  void initState() {
    super.initState();
    _fetchProducts(categories[selectedIndex]);
  }

  Future<void> _fetchProducts(String category) async {
    setState(() {
      isLoading = true;
      errorMessage = '';
    });

    try {
      final fetchedProducts = await LocalProductService.getProductsByCategory(
        category,
      );
      setState(() {
        products = fetchedProducts;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        errorMessage = 'Failed to load products. Tap to retry.';
        isLoading = false;
      });
      debugPrint('Error fetching products: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 2,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header with title and countdown timer
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Fresh Sale',
                style: GoogleFonts.museoModerno(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.red[50],
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.access_time, size: 16, color: Colors.red),
                    const SizedBox(width: 4),
                    TweenAnimationBuilder<Duration>(
                      duration: remainingTime,
                      tween: Tween(begin: remainingTime, end: Duration.zero),
                      onEnd: () {},
                      builder: (context, value, child) {
                        final hours = value.inHours;
                        final minutes = value.inMinutes % 60;
                        return Text(
                          '${hours}h ${minutes}m left',
                          style: GoogleFonts.museoModerno(
                            fontSize: 12,
                            color: Colors.red,
                            fontWeight: FontWeight.w600,
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),

          // Category Tabs
          SizedBox(
            height: 40,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: categories.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.only(right: 15),
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedIndex = index;
                      });
                      _fetchProducts(categories[index]);
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color:
                            selectedIndex == index
                                ? Colors.deepPurpleAccent
                                : Colors.grey[100],
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        categories[index],
                        style: TextStyle(
                          color:
                              selectedIndex == index
                                  ? Colors.white
                                  : Colors.black,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 20),

          // Product Grid
          if (isLoading)
            const Center(child: CircularProgressIndicator())
          else if (errorMessage.isNotEmpty)
            GestureDetector(
              onTap: () => _fetchProducts(categories[selectedIndex]),
              child: Center(
                child: Text(
                  errorMessage,
                  style: const TextStyle(color: Colors.red),
                ),
              ),
            )
          else if (products.isEmpty)
            const Center(child: Text('No products found'))
          else
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 4,
                crossAxisSpacing: 4,
                childAspectRatio: 0.65,
              ),
              itemCount: products.length,
              itemBuilder: (context, index) {
                return _buildSaleItem(products[index]);
              },
            ),
        ],
      ),
    );
  }

  Widget _buildSaleItem(Products product) {
    final hasDiscount =
        product.discountPercent != null && product.discountPercent!.isNotEmpty;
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
}
