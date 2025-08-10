import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CouponScreen extends StatefulWidget {
  const CouponScreen({super.key});

  @override
  State<CouponScreen> createState() => _CouponScreenState();
}

class _CouponScreenState extends State<CouponScreen> {
  String? _selectedCoupon;
  final List<Coupon> _coupons = [
    Coupon(
      code: 'WELCOME200',
      description: 'Get 50% OFF',
      requirement: 'Add items worth \$2 more to unlock',
    ),
    Coupon(
      code: 'CASHBACK12',
      description: 'Up to \$12.00 cashback',
      requirement: 'Add items worth \$2 more to unlock',
    ),
    Coupon(
      code: 'FEST2COST',
      description: 'Get 50% OFF for Combo',
      requirement: 'Add items worth \$28 more to unlock',
    ),
  ];

  void _copyToClipboard(String code) {
    Clipboard.setData(ClipboardData(text: code));
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('Copied $code to clipboard')));
  }

  void _applyCoupon(String code) {
    setState(() {
      _selectedCoupon = _selectedCoupon == code ? null : code;
    });
    if (_selectedCoupon == code) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Applied coupon: $code')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Coupons'), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Best offers for you',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.separated(
                itemCount: _coupons.length,
                separatorBuilder:
                    (context, index) => const SizedBox(height: 16),
                itemBuilder: (context, index) {
                  final coupon = _coupons[index];
                  return _buildCouponCard(coupon);
                },
              ),
            ),
            if (_selectedCoupon != null)
              Padding(
                padding: const EdgeInsets.only(top: 16),
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context, _selectedCoupon);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    minimumSize: const Size(double.infinity, 50),
                  ),
                  child: const Text(
                    'USE THIS COUPON',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildCouponCard(Coupon coupon) {
    final isSelected = _selectedCoupon == coupon.code;
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: isSelected ? Colors.deepPurple : Colors.grey.shade300,
          width: 1,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  coupon.code,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                InkWell(
                  onTap: () => _copyToClipboard(coupon.code),
                  child: const Text(
                    'COPY CODE',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.deepPurple,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              coupon.requirement,
              style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
            ),
            const SizedBox(height: 8),
            Text(
              coupon.description,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => _applyCoupon(coupon.code),
                style: ElevatedButton.styleFrom(
                  backgroundColor:
                      isSelected
                          ? Colors.deepPurple
                          : Colors.deepPurple.withOpacity(0.1),
                  foregroundColor:
                      isSelected ? Colors.white : Colors.deepPurple,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: Text(
                  isSelected ? 'APPLIED' : 'APPLY',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class Coupon {
  final String code;
  final String description;
  final String requirement;

  Coupon({
    required this.code,
    required this.description,
    required this.requirement,
  });
}
