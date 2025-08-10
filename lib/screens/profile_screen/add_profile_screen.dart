import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter/services.dart';
import 'dart:io';

class AddProfileScreen extends StatefulWidget {
  const AddProfileScreen({super.key});

  @override
  State<AddProfileScreen> createState() => _AddProfileScreenState();
}

class _AddProfileScreenState extends State<AddProfileScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  String? _selectedGender;
  String _selectedCountryCode = '+1';
  File? _profileImage;
  final List<String> _genders = [
    'Male',
    'Female',
    'Other',
    'Prefer not to say',
  ];
  final ImagePicker _picker = ImagePicker();

  // Validation states
  String? _nameError;
  String? _phoneError;
  String? _genderError;
  String? _imageError;

  final List<Map<String, String>> _countryCodes = [
    {'code': '+1', 'name': 'United States'},
    {'code': '+44', 'name': 'United Kingdom'},
    {'code': '+855', 'name': 'Cambodia'},
    {'code': '+86', 'name': 'China'},
    {'code': '+91', 'name': 'India'},
    {'code': '+81', 'name': 'Japan'},
    {'code': '+82', 'name': 'South Korea'},
    {'code': '+33', 'name': 'France'},
    {'code': '+49', 'name': 'Germany'},
  ];

  Future<void> _pickImage() async {
    try {
      final XFile? pickedFile = await _picker.pickImage(
        source: ImageSource.gallery,
      );
      if (pickedFile != null) {
        setState(() {
          _profileImage = File(pickedFile.path);
          _imageError = null;
        });
      }
    } catch (e) {
      setState(() {
        _imageError = 'Failed to pick image';
      });
    }
  }

  bool _validateForm() {
    bool isValid = true;

    setState(() {
      // Reset errors
      _nameError = null;
      _phoneError = null;
      _genderError = null;
      _imageError = null;

      // Validate name
      if (_nameController.text.isEmpty) {
        _nameError = 'Please enter your name';
        isValid = false;
      }

      // Validate phone
      if (_phoneController.text.isEmpty) {
        _phoneError = 'Please enter your phone number';
        isValid = false;
      } else if (!RegExp(r'^\d{8,15}$').hasMatch(_phoneController.text)) {
        _phoneError = 'Please enter a valid phone number';
        isValid = false;
      }

      // Validate gender
      if (_selectedGender == null) {
        _genderError = 'Please select your gender';
        isValid = false;
      }

      // Validate image
      if (_profileImage == null) {
        _imageError = 'Please add a profile image';
        isValid = false;
      }
    });

    return isValid;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(elevation: 0),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            const Text(
              'Don\'t worry, only you can see your personal data. No one else will be able to see it.',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey,
                fontFamily: 'MuseoModerno',
              ),
            ),
            const SizedBox(height: 30),

            // Profile Image Section with Error
            Center(
              child: Column(
                children: [
                  Stack(
                    children: [
                      GestureDetector(
                        onTap: _pickImage,
                        child: Container(
                          width: 120,
                          height: 120,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.grey.withOpacity(0.1),
                            image:
                                _profileImage != null
                                    ? DecorationImage(
                                      image: FileImage(_profileImage!),
                                      fit: BoxFit.cover,
                                    )
                                    : null,
                          ),
                          child:
                              _profileImage == null
                                  ? const Icon(
                                    Icons.person,
                                    size: 60,
                                    color: Colors.grey,
                                  )
                                  : null,
                        ),
                      ),
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: GestureDetector(
                          onTap: _pickImage,
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: const Color.fromARGB(207, 168, 85, 241),
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.white, width: 2),
                            ),
                            child: const Icon(
                              Icons.edit,
                              color: Colors.white,
                              size: 20,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  if (_imageError != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Text(
                        _imageError!,
                        style: const TextStyle(
                          color: Colors.red,
                          fontSize: 12,
                          fontFamily: 'MuseoModerno',
                        ),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Name Field with Error
            _buildTextField(
              label: 'Name',
              hintText: 'Ex. John Doe',
              controller: _nameController,
              errorText: _nameError,
            ),
            const SizedBox(height: 20),

            // Phone Number Field with Error
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Phone Number',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    fontFamily: 'MuseoModerno',
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.grey.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      // Country Code Dropdown
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        child: DropdownButton<String>(
                          value: _selectedCountryCode,
                          underline: const SizedBox(),
                          icon: const Icon(Icons.arrow_drop_down),
                          style: const TextStyle(
                            fontFamily: 'MuseoModerno',
                            color: Colors.black,
                          ),
                          items:
                              _countryCodes.map((country) {
                                return DropdownMenuItem<String>(
                                  value: country['code'],
                                  child: Text(country['code']!),
                                );
                              }).toList(),
                          onChanged: (String? newValue) {
                            setState(() {
                              _selectedCountryCode = newValue!;
                            });
                          },
                        ),
                      ),
                      // Phone Number Input
                      Expanded(
                        child: TextFormField(
                          controller: _phoneController,
                          keyboardType: TextInputType.phone,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                          ],
                          decoration: const InputDecoration(
                            hintText: 'Enter Phone Number',
                            hintStyle: TextStyle(
                              fontFamily: 'MuseoModerno',
                              color: Colors.grey,
                            ),
                            border: InputBorder.none,
                            contentPadding: EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 14,
                            ),
                          ),
                          style: const TextStyle(fontFamily: 'MuseoModerno'),
                        ),
                      ),
                    ],
                  ),
                ),
                if (_phoneError != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 8, left: 16),
                    child: Text(
                      _phoneError!,
                      style: const TextStyle(
                        color: Colors.red,
                        fontSize: 12,
                        fontFamily: 'MuseoModerno',
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 20),

            // Gender Dropdown with Error
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Gender',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    fontFamily: 'MuseoModerno',
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.grey.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: DropdownButtonFormField<String>(
                    value: _selectedGender,
                    hint: const Text(
                      'Male',
                      style: TextStyle(
                        fontFamily: 'MuseoModerno',
                        color: Colors.grey,
                      ),
                    ),
                    items:
                        _genders.map((String value) {
                          return DropdownMenuItem<String>(
                            value: value,
                            child: Text(
                              value,
                              style: const TextStyle(
                                fontFamily: 'MuseoModerno',
                              ),
                            ),
                          );
                        }).toList(),
                    onChanged: (newValue) {
                      setState(() {
                        _selectedGender = newValue;
                        _genderError = null;
                      });
                    },
                    decoration: const InputDecoration(border: InputBorder.none),
                    isExpanded: true,
                  ),
                ),
                if (_genderError != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 8, left: 16),
                    child: Text(
                      _genderError!,
                      style: const TextStyle(
                        color: Colors.red,
                        fontSize: 12,
                        fontFamily: 'MuseoModerno',
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 40),

            // Complete Profile Button
            _buildGradientButton(
              text: 'Complete Profile',
              onPressed: () {
                if (_validateForm()) {
                  // Format phone number with country code
                  final fullPhoneNumber =
                      '$_selectedCountryCode${_phoneController.text}';
                  print('Complete profile with phone: $fullPhoneNumber');
                  Navigator.pushReplacementNamed(context, '/Location');
                }
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField({
    required String label,
    required String hintText,
    required TextEditingController controller,
    String? errorText,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            fontFamily: 'MuseoModerno',
          ),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          onChanged: (value) {
            if (value.isNotEmpty) {
              setState(() {
                _nameError = null;
              });
            }
          },
          decoration: InputDecoration(
            hintText: hintText,
            hintStyle: const TextStyle(
              fontFamily: 'MuseoModerno',
              color: Colors.grey,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
            filled: true,
            fillColor: Colors.grey.withOpacity(0.1),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 14,
            ),
          ),
          style: const TextStyle(fontFamily: 'MuseoModerno'),
        ),
        if (errorText != null)
          Padding(
            padding: const EdgeInsets.only(top: 8, left: 16),
            child: Text(
              errorText,
              style: const TextStyle(
                color: Colors.red,
                fontSize: 12,
                fontFamily: 'MuseoModerno',
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildGradientButton({
    required String text,
    required VoidCallback onPressed,
  }) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            Color.fromARGB(255, 197, 135, 255),
            Color.fromARGB(255, 114, 9, 219),
          ],
          stops: [0.0, 1.0],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(40),
        boxShadow: [
          BoxShadow(
            color: Colors.purple.withOpacity(0.3),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: Text(
          text,
          style: const TextStyle(
            fontSize: 18,
            fontFamily: 'MuseoModerno',
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
