import 'package:flutter/material.dart';
import 'package:moonlight_store/screens/Payments/Add_Card.dart';
import 'package:moonlight_store/screens/Payments/Payment.dart';
import 'package:url_launcher/url_launcher.dart';

class PaymentMethods extends StatefulWidget {
  const PaymentMethods({super.key});

  @override
  State<PaymentMethods> createState() => _PaymentMethodsState();
}

class _PaymentMethodsState extends State<PaymentMethods> {
  int? _selectedCashWallet; // 0 for KHQR, 1 for Wallet
  int? _selectedDigital; // 0 for Paypal, 1 for Apple Pay, 2 for Google Pay
  bool _isProcessing = false;

  Future<void> _confirmPayment() async {
    if (_selectedCashWallet == null && _selectedDigital == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a payment method')),
      );
      return;
    }

    setState(() => _isProcessing = true);

    // If KHQR is selected, open KHQR payment flow
    if (_selectedCashWallet == 0) {
      await _handleKHQRPayment();
      if (!mounted) return;
      setState(() => _isProcessing = false);
      return;
    }

    // Simulate other payment processing
    await Future.delayed(const Duration(seconds: 2));

    if (!mounted) return;

    Navigator.push(
      context,
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 500),
        pageBuilder: (_, __, ___) => const Payment(),
        transitionsBuilder: (_, animation, __, child) {
          return FadeTransition(opacity: animation, child: child);
        },
      ),
    );

    setState(() => _isProcessing = false);
  }

  Future<void> _handleKHQRPayment() async {
    // Show dialog with options to scan QR or open bank app
    final result = await showDialog<bool>(
      context: context,
      builder:
          (context) => AlertDialog(
            title: const Text('KHQR Payment'),
            content: const Text('Choose how you want to pay with KHQR'),
            actions: [
              TextButton(
                onPressed:
                    () => Navigator.pop(context, true), // true for scan QR
                child: const Text('Scan QR Code'),
              ),
              TextButton(
                onPressed:
                    () => Navigator.pop(context, false), // false for bank app
                child: const Text('Open Bank App'),
              ),
            ],
          ),
    );

    if (result == null) return; // User cancelled

    if (result == true) {
      // Open QR scanner
      _openQRScanner();
    } else {
      // Open bank app (example for ABA Bank)
      const url = 'aba://';
      if (await canLaunchUrl(Uri.parse(url))) {
        await launchUrl(Uri.parse(url));
      } else {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Could not find bank app to open')),
        );
      }
    }
  }

  void _openQRScanner() {
    // In a real app, you would integrate with a QR scanner package
    // For now, we'll simulate it with a dialog
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: const Text('Scan KHQR Code'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Image.asset('assets/icons/ABA_QR.jpg', height: 200),
                ),
                const SizedBox(height: 20),
                const Text('Align the QR code within the frame to scan'),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Cancel'),
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  _showPaymentSuccess();
                },
                child: const Text('Confirm Payment'),
              ),
            ],
          ),
    );
  }

  void _showPaymentSuccess() {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: const Text('Payment Successful'),
            content: const Text(
              'Your payment via KHQR has been processed successfully.',
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const Payment()),
                  );
                },
                child: const Text('OK'),
              ),
            ],
          ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Payment Methods'), centerTitle: true),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // KHQR option
                  _buildRadioOption(
                    icon:
                        'assets/icons/KHQR.png', // Make sure you have this asset
                    title: 'KHQR',
                    subtitle: 'Scan QR or pay via bank app',
                    isSelected: _selectedCashWallet == 0,
                    onTap:
                        () => setState(() {
                          _selectedCashWallet = 0;
                          _selectedDigital = null;
                        }),
                  ),

                  const SizedBox(height: 12),

                  // Wallet option
                  _buildRadioOption(
                    icon: 'assets/icons/wallet.png',
                    title: 'Wallet',
                    subtitle: 'Wallet',
                    isSelected: _selectedCashWallet == 1,
                    onTap:
                        () => setState(() {
                          _selectedCashWallet = 1;
                          _selectedDigital = null;
                        }),
                  ),

                  const SizedBox(height: 12),

                  // Add Card option
                  _buildAddCardOption(),

                  const SizedBox(height: 24),

                  // More Payment Options section
                  const Text(
                    'More Payment Options',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 12),

                  // PayPal option
                  _buildDigitalOption(
                    icon: 'assets/icons/Paypal.png',
                    title: 'Paypal',
                    isSelected: _selectedDigital == 0,
                    onTap:
                        () => setState(() {
                          _selectedDigital = 0;
                          _selectedCashWallet = null;
                        }),
                  ),

                  const SizedBox(height: 12),

                  // Apple Pay option
                  _buildDigitalOption(
                    icon: 'assets/icons/Apple_pay.png',
                    title: 'Apple Pay',
                    isSelected: _selectedDigital == 1,
                    onTap:
                        () => setState(() {
                          _selectedDigital = 1;
                          _selectedCashWallet = null;
                        }),
                  ),

                  const SizedBox(height: 12),

                  // Google Pay option
                  _buildDigitalOption(
                    icon: 'assets/icons/google.png',
                    title: 'Google Pay',
                    isSelected: _selectedDigital == 2,
                    onTap:
                        () => setState(() {
                          _selectedDigital = 2;
                          _selectedCashWallet = null;
                        }),
                  ),
                ],
              ),
            ),
          ),

          // Confirm Payment Button
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: SizedBox(
              width: double.infinity,
              child:
                  _isProcessing
                      ? _buildProcessingButton()
                      : ElevatedButton(
                        onPressed: _confirmPayment,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.deepPurple,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text(
                          'Confirm Payment',
                          style: TextStyle(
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
    );
  }

  Widget _buildRadioOption({
    required String icon,
    required String title,
    required String subtitle,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isSelected ? Colors.deepPurple : Colors.grey.shade300,
            width: 1,
          ),
        ),
        child: Row(
          children: [
            Image.asset(icon, width: 30, height: 30),
            const SizedBox(width: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  subtitle,
                  style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
                ),
              ],
            ),
            const Spacer(),
            Radio<int>(
              value: isSelected ? 1 : 0,
              groupValue: 1,
              onChanged: (value) => onTap(),
              activeColor: Colors.deepPurple,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAddCardOption() {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const AddCard()),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: Colors.grey.shade300, width: 1),
        ),
        child: Row(
          children: [
            Image.asset('assets/icons/credit-card.png', width: 30, height: 30),
            const SizedBox(width: 16),
            const Text(
              'Credit & Debit Card',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const Spacer(),
            Text(
              'Add Card',
              style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDigitalOption({
    required String icon,
    required String title,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isSelected ? Colors.deepPurple : Colors.grey.shade300,
            width: 1,
          ),
        ),
        child: Row(
          children: [
            Image.asset(icon, width: 30, height: 30),
            const SizedBox(width: 16),
            Text(
              title,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const Spacer(),
            Radio<int>(
              value: isSelected ? 1 : 0,
              groupValue: 1,
              onChanged: (value) => onTap(),
              activeColor: Colors.deepPurple,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProcessingButton() {
    return ElevatedButton(
      onPressed: null,
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.deepPurple.withOpacity(0.7),
        padding: const EdgeInsets.symmetric(vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      child: const SizedBox(
        height: 24,
        width: 24,
        child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
      ),
    );
  }
}
