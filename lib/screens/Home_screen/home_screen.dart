import 'dart:async';
import 'package:flutter/material.dart';
import 'package:moonlight_store/Data/Carousel_image.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:moonlight_store/screens/Category/ProductListingScreen.dart';
import 'package:moonlight_store/screens/Home_screen/fresh_sale.dart';
import 'package:moonlight_store/screens/search_screen/Search_screen.dart';

List<Widget> carouselItems =
    images.map((item) {
      return Container(
        margin: const EdgeInsets.symmetric(horizontal: 8),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Image.asset(item, fit: BoxFit.cover, width: double.infinity),
        ),
      );
    }).toList();

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final PageController _pageController = PageController(initialPage: 0);

  final TextEditingController searchController = TextEditingController();
  int _currentIndex = 0;
  late Timer timer;

  @override
  void initState() {
    super.initState();
    startAutoPlay();
  }

  @override
  void dispose() {
    timer.cancel();
    _pageController.dispose();
    super.dispose();
  }

  void startAutoPlay() {
    timer = Timer.periodic(const Duration(seconds: 3), (timer) {
      if (_currentIndex < images.length - 1) {
        _currentIndex++;
      } else {
        _currentIndex = 0;
      }
      _pageController.animateToPage(
        _currentIndex,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    });
  }

  Widget dot(bool isActive) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4),
      height: 8,
      width: 8,
      decoration: BoxDecoration(
        color: isActive ? Colors.white : Colors.grey.withOpacity(0.5),
        shape: BoxShape.circle,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildHeaderApp(context),
            const SizedBox(height: 20),
            _buildCarouselSlider(),
            const SizedBox(height: 20),
            _buildCategoryList(),
            const SizedBox(height: 20),
            FreshSale(),
            const SizedBox(height: 20),

            // Add other widgets here
          ],
        ),
      ),
    );
  }

  Widget _buildCarouselSlider() {
    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.25,
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          // Image carousel
          PageView.builder(
            controller: _pageController,
            itemCount: images.length,
            onPageChanged: (index) {
              setState(() {
                _currentIndex = index;
              });
            },
            itemBuilder: (context, index) {
              return carouselItems[index];
            },
          ),

          // Dot indicators overlay
          Positioned(
            bottom: 10,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: const Color.fromARGB(
                  255,
                  237,
                  236,
                  236,
                ).withOpacity(0.4),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: List.generate(images.length, (index) {
                  return dot(index == _currentIndex);
                }),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeaderApp(BuildContext context) {
    return Container(
      height: 180,
      decoration: BoxDecoration(
        image: const DecorationImage(
          image: AssetImage('assets/images/headerbg.jpg'),
          fit: BoxFit.cover,
        ),
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(30),
          bottomRight: Radius.circular(30),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Location Text (Row 1)
            Text(
              'Location',
              style: GoogleFonts.museoModerno(
                fontSize: 14,
                color: Colors.white.withOpacity(0.8),
              ),
            ),
            const SizedBox(height: 4),

            // Location Details (Row 2)
            Row(
              children: [
                SvgPicture.asset(
                  'assets/icons/map-pin.svg',
                  width: 16,
                  color: Colors.white,
                ),
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: () => _getCurrentLocation(context),
                  child: Text(
                    'Phnum Penh, Cam',

                    style: GoogleFonts.museoModerno(
                      fontSize: 16,
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const Spacer(),
                IconButton(
                  icon: SvgPicture.asset(
                    'assets/icons/Notification.svg',
                    width: 24,
                    color: Colors.white,
                  ),
                  onPressed: () {},
                ),
              ],
            ),
            const SizedBox(height: 15),

            // Search Bar + Filter (Row 3)
            Row(
              children: [
                // Search TextField (Expanded to take remaining space)
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 12, right: 8),
                          child: SvgPicture.asset(
                            'assets/icons/search.svg',
                            width: 20,
                            color: const Color.fromARGB(255, 112, 12, 188),
                          ),
                        ),
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder:
                                      (context) => SearchScreen(
                                        initialQuery: searchController.text,
                                      ),
                                ),
                              );
                            },
                            child: AbsorbPointer(
                              child: TextField(
                                controller: searchController,
                                decoration: InputDecoration(
                                  hintText: 'Search...',
                                  hintStyle: GoogleFonts.museoModerno(
                                    color: Colors.grey[400],
                                  ),
                                  border: InputBorder.none,
                                  contentPadding: const EdgeInsets.only(
                                    bottom: 2,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(width: 10),
                // Filter Icon Button
                Container(
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(88, 255, 255, 255),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: IconButton(
                    icon: Image.asset(
                      'assets/icons/filter.png',
                      width: 24,
                      color: const Color.fromARGB(255, 242, 241, 241),
                    ),
                    onPressed: () => _openFilter(context),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _getCurrentLocation(BuildContext context) {
    // Implement location service here
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('Fetching current location...')));
  }

  void _openFilter(BuildContext context) {
    // Open filter dialog/screen
    showModalBottomSheet(
      context: context,
      builder:
          (ctx) => Container(
            padding: EdgeInsets.all(20),
            child: Text('Filter options here'),
          ),
    );
  }

  Widget _buildCategoryList() {
    final List<Map<String, String>> categories = [
      {'name': 'shirts', 'icon': 't-shirt'},
      {'name': 'pants', 'icon': 'pant'},
      {'name': 'jackets', 'icon': 'jacket'},
      {'name': 'dress', 'icon': 'dress'},
      {'name': 'shoes', 'icon': 'Shoes'},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Category',
                style: GoogleFonts.museoModerno(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              GestureDetector(
                onTap: () {
                  Navigator.pushNamed(context, '/AllCategory');
                },
                child: Text(
                  'See All',
                  style: GoogleFonts.museoModerno(
                    fontSize: 14,
                    color: Colors.grey[600],
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 15),
        SizedBox(
          height: 100,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 15),
            itemCount: categories.length,
            itemBuilder: (context, index) {
              final category = categories[index];
              return GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder:
                          (context) => ProductListingScreen(
                            categoryName:
                                category['name']!, // Exact match with JSON
                          ),
                    ),
                  );
                },
                child: Padding(
                  padding: const EdgeInsets.only(right: 20),
                  child: Column(
                    children: [
                      Container(
                        width: 60,
                        height: 60,
                        decoration: BoxDecoration(
                          color: Colors.grey[200],
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Center(
                          child: Image.asset(
                            'assets/icons/${category['icon']}.png',
                            fit: BoxFit.cover,
                            width: 30,
                            errorBuilder:
                                (context, error, stackTrace) => Icon(
                                  Icons.category,
                                  size: 30,
                                  color: Colors.grey,
                                ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        category['name']!,
                        style: GoogleFonts.museoModerno(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
