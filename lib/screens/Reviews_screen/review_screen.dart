import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ReviewScreen extends StatelessWidget {
  const ReviewScreen({super.key});

  Widget _buildFilterChip(String label, {bool selected = false}) {
    return Chip(
      label: Text(
        label,
        style: GoogleFonts.museoModerno(
          fontSize: 12,
          color: selected ? Colors.white : const Color(0xFF7B7A7A),
        ),
      ),
      backgroundColor: selected ? Colors.deepPurpleAccent : Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(
          color: selected ? Colors.deepPurpleAccent : const Color(0xFF7B7A7A),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Reviews',
          style: GoogleFonts.museoModerno(
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Rating Summary
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Left: Average rating
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '4.5',
                      style: GoogleFonts.museoModerno(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: List.generate(
                        5,
                        (index) => const Icon(
                          Icons.star,
                          color: Colors.orange,
                          size: 20,
                        ),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '(107 Reviews)',
                      style: GoogleFonts.museoModerno(
                        fontSize: 14,
                        color: const Color(0xFF7B7A7A),
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: 20),
                // Right: Rating bars
                Expanded(
                  child: Column(
                    children: List.generate(5, (index) {
                      final star = 5 - index;
                      final widthFactor =
                          [0.9, 0.6, 0.4, 0.2, 0.1][index]; // Mock data
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 2),
                        child: Row(
                          children: [
                            Text(
                              star.toString(),
                              style: GoogleFonts.museoModerno(fontSize: 14),
                            ),
                            const SizedBox(width: 4),
                            Expanded(
                              child: Stack(
                                children: [
                                  Container(
                                    height: 8,
                                    decoration: BoxDecoration(
                                      color: Colors.grey.shade300,
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                  ),
                                  FractionallySizedBox(
                                    widthFactor: widthFactor,
                                    child: Container(
                                      height: 8,
                                      decoration: BoxDecoration(
                                        color: Colors.deepPurpleAccent,
                                        borderRadius: BorderRadius.circular(4),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    }),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Search Bar and Filter Button Row
            Row(
              children: [
                Expanded(
                  child: Container(
                    height: 40,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.search,
                          size: 20,
                          color: Colors.deepPurpleAccent,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: TextField(
                            decoration: InputDecoration(
                              hintText: 'Search in reviews',
                              hintStyle: GoogleFonts.museoModerno(
                                fontSize: 14,
                                color: const Color(0xFF7B7A7A),
                              ),
                              border: InputBorder.none,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 10),
              ],
            ),
            const SizedBox(height: 12),

            // Filter Chips
            Wrap(
              spacing: 8,
              children: [
                _buildFilterChip('All'),
                _buildFilterChip('Verified', selected: true),
                _buildFilterChip('Latest', selected: true),
                _buildFilterChip('Detailed Reviews'),
              ],
            ),

            const SizedBox(height: 20),
            Expanded(
              child: ListView(
                children: [
                  _buildReviewItem(
                    name: 'Dale Thiel',
                    time: '11 months ago',
                    rating: 5.0,
                    review:
                        'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt',
                    avatar: 'assets/images/user1.png',
                  ),
                  const Divider(height: 40),
                  _buildReviewItem(
                    name: 'Tiffany Nitzsche',
                    time: '11 months ago',
                    rating: 5.0,
                    review:
                        'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt',
                    avatar: 'assets/images/user2.png',
                  ),
                  const Divider(height: 40),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 20),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurpleAccent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                  child: Text(
                    'Write Review',
                    style: GoogleFonts.museoModerno(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildReviewItem({
    required String name,
    required String time,
    required double rating,
    required String review,
    required String avatar,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            CircleAvatar(radius: 20, backgroundImage: AssetImage(avatar)),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        name,
                        style: GoogleFonts.museoModerno(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(width: 4),
                      const Icon(
                        Icons.verified,
                        size: 16,
                        color: Colors.deepPurple,
                      ),
                    ],
                  ),
                  Text(
                    time,
                    style: GoogleFonts.museoModerno(
                      fontSize: 12,
                      color: const Color(0xFF7B7A7A),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          review,
          style: GoogleFonts.museoModerno(
            fontSize: 14,
            color: const Color(0xFF7B7A7A),
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Row(
              children: List.generate(
                5,
                (index) =>
                    const Icon(Icons.star, size: 16, color: Colors.amber),
              ),
            ),
            const SizedBox(width: 4),
            Text(
              rating.toString(),
              style: GoogleFonts.museoModerno(
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
