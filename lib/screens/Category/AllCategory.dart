import 'package:flutter/material.dart';

class Allcategory extends StatelessWidget {
  const Allcategory({super.key});

  final List<Map<String, dynamic>> categories = const [
    {'icon': Icons.checkroom, 'label': 'Clothes'},
    {'icon': Icons.electrical_services, 'label': 'Electronics'},
    {'icon': Icons.directions_run, 'label': 'Shoes'},
    {'icon': Icons.watch, 'label': 'Watch'},
    {'icon': Icons.work, 'label': 'Bags'},
    {'icon': Icons.chair, 'label': 'Furniture'},
    {'icon': Icons.toys, 'label': 'Toys'},
    {'icon': Icons.kitchen, 'label': 'Kitchen'},
    {'icon': Icons.remove_red_eye, 'label': 'Glasses'},
    {'icon': Icons.diamond, 'label': 'Jewelry'},
    {'icon': Icons.laptop, 'label': 'Laptops'},
    {'icon': Icons.phone_android, 'label': 'Mobile'},
    {'icon': Icons.camera_alt, 'label': 'Camera'},
    {'icon': Icons.pets, 'label': 'Pet Food'},
    {'icon': Icons.face_retouching_natural, 'label': 'Skin Care'},
    {'icon': Icons.fitness_center, 'label': 'Fitness'},
    {'icon': Icons.security, 'label': 'Security'},
    {'icon': Icons.build, 'label': 'Hardware'},
    {'icon': Icons.card_giftcard, 'label': 'Gifts'},
    {'icon': Icons.more_horiz, 'label': 'Other'},
  ];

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
        centerTitle: true,
        title: const Text(
          'Category',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 10),
            // Grid of Categories
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: GridView.builder(
                  itemCount: categories.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 4,
                    mainAxisSpacing: 20,
                    crossAxisSpacing: 10,
                    childAspectRatio: 0.85,
                  ),
                  itemBuilder: (context, index) {
                    final item = categories[index];
                    return Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.deepPurpleAccent.shade100.withOpacity(
                              0.1,
                            ),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            item['icon'],
                            color: Colors.deepPurpleAccent,
                            size: 28,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          item['label'],
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
