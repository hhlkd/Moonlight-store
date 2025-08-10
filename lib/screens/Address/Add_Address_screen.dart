import 'package:flutter/material.dart';

class AddAddressScreen extends StatefulWidget {
  const AddAddressScreen({super.key});

  @override
  State<AddAddressScreen> createState() => _AddAddressScreenState();
}

class _AddAddressScreenState extends State<AddAddressScreen> {
  final _formKey = GlobalKey<FormState>();
  String _addressType = 'Home';
  final TextEditingController _completeAddressController =
      TextEditingController();
  final TextEditingController _floorController = TextEditingController();
  final TextEditingController _landmarkController = TextEditingController();

  final List<String> _addressTypes = [
    'Home',
    "Parent's House",
    'Farm House',
    'Other',
  ];

  @override
  void dispose() {
    _completeAddressController.dispose();
    _floorController.dispose();
    _landmarkController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add New Address'), centerTitle: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              const Text(
                'Reader',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              const Text(
                'Chambers St',
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),
              const SizedBox(height: 8),
              const Text('Warren', style: TextStyle(fontSize: 16)),
              const SizedBox(height: 24),

              // Save address as
              const Text(
                'Save address as *',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              // Address type chips
              SizedBox(
                height: 50,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: _addressTypes.length,
                  itemBuilder: (context, index) {
                    final type = _addressTypes[index];
                    return Padding(
                      padding: const EdgeInsets.only(right: 8.0),
                      child: ChoiceChip(
                        label: Text(type),
                        selected: _addressType == type,
                        onSelected: (selected) {
                          setState(() {
                            _addressType = type;
                          });
                        },
                        selectedColor: Colors.deepPurple,
                        labelStyle: TextStyle(
                          color:
                              _addressType == type
                                  ? Colors.white
                                  : Colors.black,
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 24),

              // Complete address
              const Text(
                'Complete address *',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: _completeAddressController,
                decoration: const InputDecoration(
                  hintText: 'Enter your complete address',
                  border: OutlineInputBorder(),
                ),
                maxLines: 3,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your address';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),

              // Floor
              const Text(
                'Floor',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: _floorController,
                decoration: const InputDecoration(
                  hintText: 'Enter Floor',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),

              // Landmark
              const Text(
                'Landmark',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: _landmarkController,
                decoration: const InputDecoration(
                  hintText: 'Enter Landmark',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 40),

              // Save address button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _saveAddress,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'Save address',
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
      ),
    );
  }

  void _saveAddress() {
    if (_formKey.currentState!.validate()) {
      // Create address object with all details
      final newAddress = {
        'type': _addressType,
        'address': _completeAddressController.text,
        'floor': _floorController.text,
        'landmark': _landmarkController.text,
      };

      // Here you would typically save to database or state management
      print('New address saved: $newAddress');

      // Return to previous screen with the new address
      Navigator.pop(context, newAddress);
    }
  }
}
