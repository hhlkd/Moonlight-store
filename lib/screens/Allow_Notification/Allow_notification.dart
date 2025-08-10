import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';

class AllowNotification extends StatefulWidget {
  const AllowNotification({super.key});

  @override
  State<AllowNotification> createState() => _AllowNotificationState();
}

class _AllowNotificationState extends State<AllowNotification> {
  bool _isLoading = false;
  String _errorMessage = '';

  Future<void> _requestNotificationPermission() async {
    setState(() {
      _isLoading = true;
      _errorMessage = '';
    });

    try {
      final status = await Permission.notification.request();

      if (status.isGranted) {
        // Navigate to next screen on success
        if (mounted) Navigator.pushReplacementNamed(context, '/home');
      } else if (status.isDenied) {
        setState(
          () => _errorMessage = 'Notifications disabled. Enable in settings.',
        );
      } else if (status.isPermanentlyDenied) {
        await openAppSettings();
      }
    } catch (e) {
      setState(() => _errorMessage = 'Error: ${e.toString()}');
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Enable Notification Access',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            const Text(
              'Enable notifications to receive real-time\nupdates on your Order.',
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 40),

            // Allow Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _isLoading ? null : _requestNotificationPermission,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  backgroundColor: Colors.purple,
                ),
                child:
                    _isLoading
                        ? const CircularProgressIndicator(color: Colors.white)
                        : const Text(
                          'Allow Notification',
                          style: TextStyle(fontSize: 18, color: Colors.white),
                        ),
              ),
            ),
            const SizedBox(height: 20),

            // Maybe Later Button
            Center(
              child: TextButton(
                onPressed:
                    _isLoading
                        ? null
                        : () =>
                            Navigator.pushReplacementNamed(context, '/Home'),
                child: const Text(
                  'Maybe Later',
                  style: TextStyle(
                    color: Colors.purple,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            // Error Message
            if (_errorMessage.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 20),
                child: Text(
                  _errorMessage,
                  style: const TextStyle(color: Colors.red),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
