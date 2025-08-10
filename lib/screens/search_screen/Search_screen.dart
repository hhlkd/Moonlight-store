import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key, this.initialQuery = ''});
  final String initialQuery;

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  List<String> recentSearches = [];
  List<dynamic> allProducts = [];
  List<dynamic> searchResults = [];
  final TextEditingController searchController = TextEditingController();
  bool isLoading = true;
  bool isSearching = false;

  @override
  void initState() {
    super.initState();
    searchController.text = widget.initialQuery;
    searchController.addListener(() {
      setState(() {}); // update suffixIcon when text changes
    });
    _loadProducts();
    if (widget.initialQuery.isNotEmpty) {
      performSearch();
    }
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  Future<void> _loadProducts() async {
    try {
      final String jsonString = await rootBundle.loadString(
        'assets/data/products.json',
      );
      final data = json.decode(jsonString);
      print("Loaded products count: ${data.length}"); // debug print
      setState(() {
        allProducts = List<dynamic>.from(data);
        isLoading = false;
      });
    } catch (e) {
      setState(() => isLoading = false);
      print('Error loading products: $e');
    }
  }

  void performSearch() {
    final query = searchController.text.trim().toLowerCase();

    if (query.isEmpty) {
      setState(() {
        isSearching = false;
        searchResults.clear();
      });
      return;
    }

    final results =
        allProducts.where((product) {
          final title = product['title']?.toString().toLowerCase() ?? '';
          final category = product['category']?.toString().toLowerCase() ?? '';
          return title.contains(query) || category.contains(query);
        }).toList();

    print('Search query: "$query"');
    print('Search results found: ${results.length}');

    setState(() {
      isSearching = true;
      searchResults = results;
      if (!recentSearches.contains(query)) {
        recentSearches.insert(0, query);
        if (recentSearches.length > 5) recentSearches.removeLast();
      }
    });
  }

  void clearSearch() {
    searchController.clear();
    setState(() {
      isSearching = false;
      searchResults.clear();
    });
  }

  void removeRecentSearch(String item) {
    setState(() => recentSearches.remove(item));
  }

  Widget _buildProductCard(Map<String, dynamic> product) {
    final imageUrl = product['images']?[0]?['url'] ?? '';
    final price = product['price'] ?? 0.0;
    final rating = product['rating'] ?? 0.0;

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        contentPadding: const EdgeInsets.all(12),
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child:
              imageUrl.isNotEmpty
                  ? Image.asset(
                    imageUrl,
                    width: 60,
                    height: 60,
                    fit: BoxFit.cover,
                    errorBuilder:
                        (_, __, ___) => const Icon(Icons.image, size: 60),
                  )
                  : const Icon(Icons.image, size: 60),
        ),
        title: Text(
          product['title'] ?? 'Unknown',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(product['category'] ?? ''),
            const SizedBox(height: 4),
            Row(
              children: [
                Icon(Icons.star, color: Colors.amber.shade600, size: 16),
                const SizedBox(width: 4),
                Text(rating.toString()),
              ],
            ),
          ],
        ),
        trailing: Text(
          '\$${price.toStringAsFixed(2)}',
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
      ),
    );
  }

  Widget _buildSearchResults() {
    if (searchResults.isEmpty) {
      return const Center(child: Text('No products found'));
    }
    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 8),
      itemCount: searchResults.length,
      itemBuilder:
          (_, index) => _buildProductCard(
            Map<String, dynamic>.from(searchResults[index]),
          ),
    );
  }

  Widget _buildRecentItems() {
    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (recentSearches.isNotEmpty) ...[
          const Text(
            'Recent Searches',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            children:
                recentSearches
                    .map(
                      (query) => Chip(
                        label: Text(query),
                        deleteIcon: const Icon(Icons.close, size: 16),
                        onDeleted: () => removeRecentSearch(query),
                      ),
                    )
                    .toList(),
          ),
          const SizedBox(height: 20),
        ],
        const Text(
          'Recently Viewed',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Expanded(
          child: ListView.separated(
            itemCount: allProducts.length < 5 ? allProducts.length : 5,
            separatorBuilder: (_, __) => const Divider(height: 1),
            itemBuilder:
                (_, index) => _buildProductCard(
                  Map<String, dynamic>.from(allProducts[index]),
                ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Material(
            shape: const CircleBorder(),
            color: Colors.grey.shade100,
            child: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () => Navigator.pop(context),
              splashRadius: 20,
            ),
          ),
        ),
        title: const Text('Search', style: TextStyle(color: Colors.black)),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
              const SizedBox(height: 16),
              TextField(
                controller: searchController,
                decoration: InputDecoration(
                  hintText: "Search products...",
                  filled: true,
                  fillColor: Colors.grey[100],
                  contentPadding: const EdgeInsets.symmetric(horizontal: 20),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide.none,
                  ),
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon:
                      searchController.text.isEmpty
                          ? null
                          : IconButton(
                            icon: const Icon(Icons.clear),
                            onPressed: clearSearch,
                          ),
                ),
                onChanged: (value) {
                  if (value.isNotEmpty) {
                    performSearch();
                  } else {
                    setState(() {
                      isSearching = false;
                      searchResults.clear();
                    });
                  }
                },
              ),
              const SizedBox(height: 20),
              Expanded(
                child:
                    isSearching ? _buildSearchResults() : _buildRecentItems(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
