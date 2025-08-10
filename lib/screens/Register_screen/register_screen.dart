import 'package:flutter/material.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _agreeToTerms = false;
  bool _obscurePassword = true;
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: Stack(
        children: [
          // Top-right decorative boxes
          Align(
            alignment: Alignment.topRight,
            child: Stack(
              alignment: Alignment.topRight,
              children: [
                // Bigger box (at back)
                Container(
                  width: 90,
                  height: 90,
                  decoration: const BoxDecoration(
                    color: Color.fromARGB(210, 116, 3, 197),
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(180),
                    ),
                  ),
                ),

                // Smaller box (in front)
                Container(
                  width: 80,
                  height: 80,
                  decoration: const BoxDecoration(
                    color: Color.fromARGB(210, 116, 3, 197),
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(180),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Bottom-left decorative boxes
          Positioned(
            bottom: 0,
            left: 0,
            child: Stack(
              alignment: Alignment.bottomLeft,
              children: [
                // Bigger box (at back)
                Container(
                  width: 90,
                  height: 90,
                  decoration: const BoxDecoration(
                    color: Color.fromARGB(210, 116, 3, 197),
                    borderRadius: BorderRadius.only(
                      topRight: Radius.circular(180),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Main content
          SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: MediaQuery.of(context).size.height,
              ),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 40),
                    const Text(
                      'Create account',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'MuseoModerno',
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'fill your information below\nor register with social account',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey,
                        fontFamily: 'MuseoModerno',
                      ),
                    ),
                    const SizedBox(height: 32),

                    // Name field
                    _buildTextField(
                      label: 'Name',
                      hintText: 'enter your name',
                      controller: _nameController,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your name';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),

                    // Email field
                    _buildTextField(
                      label: 'Email',
                      hintText: 'example@gmail.com',
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your email';
                        }
                        if (!RegExp(
                          r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                        ).hasMatch(value)) {
                          return 'Please enter a valid email';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),

                    // Password field
                    _buildTextField(
                      label: 'Password',
                      hintText: 'enter your password',
                      controller: _passwordController,
                      obscureText: _obscurePassword,
                      suffixIcon: IconButton(
                        icon: Icon(
                          _obscurePassword
                              ? Icons.visibility_off
                              : Icons.visibility,
                        ),
                        onPressed:
                            () => setState(
                              () => _obscurePassword = !_obscurePassword,
                            ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your password';
                        }
                        if (value.length < 6) {
                          return 'Password must be at least 6 characters';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),

                    // Terms checkbox with validation
                    FormField<bool>(
                      validator: (value) {
                        if (value == false) {
                          return 'You must agree to the terms';
                        }
                        return null;
                      },
                      builder: (state) {
                        return Column(
                          children: [
                            Row(
                              children: [
                                Checkbox(
                                  value: _agreeToTerms,
                                  onChanged: (value) {
                                    setState(() {
                                      _agreeToTerms = value ?? false;
                                    });
                                    state.didChange(value);
                                  },
                                  activeColor: const Color.fromARGB(
                                    207,
                                    168,
                                    85,
                                    241,
                                  ),
                                ),
                                const Text(
                                  'Agree with Term & Condition',
                                  style: TextStyle(
                                    fontFamily: 'MuseoModerno',
                                    color: Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                            if (state.hasError)
                              Padding(
                                padding: const EdgeInsets.only(left: 16),
                                child: Text(
                                  state.errorText!,
                                  style: const TextStyle(
                                    color: Colors.red,
                                    fontSize: 12,
                                    fontFamily: 'MuseoModerno',
                                  ),
                                ),
                              ),
                          ],
                        );
                      },
                    ),
                    const SizedBox(height: 24),

                    // Register button
                    _buildButton(
                      text: 'Sign Up',
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          // Form is valid, proceed with registration
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Registration successful!'),
                              backgroundColor: Colors.green,
                            ),
                            // go to verify screen
                          );
                          Navigator.pushNamed(context, '/Verify');

                          // You can add your registration logic here
                        }
                      },
                    ),
                    const SizedBox(height: 24),
                    _buildOrDivider(),
                    const SizedBox(height: 24),
                    _buildSocialConnect(),
                    const SizedBox(height: 24),
                    _buildSignUpPrompt(),
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTextField({
    required String label,
    required String hintText,
    required TextEditingController controller,
    TextInputType? keyboardType,
    bool obscureText = false,
    Widget? suffixIcon,
    String? Function(String?)? validator,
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
          obscureText: obscureText,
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
            suffixIcon: suffixIcon,
            errorStyle: const TextStyle(
              fontFamily: 'MuseoModerno',
              fontSize: 12,
            ),
          ),
          keyboardType: keyboardType,
          validator: validator,
          style: const TextStyle(fontFamily: 'MuseoModerno'),
        ),
      ],
    );
  }

  Widget _buildButton({required String text, required VoidCallback onPressed}) {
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

  Widget _buildOrDivider() {
    return Row(
      children: [
        const Expanded(child: Divider(thickness: 1)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            'Or',
            style: TextStyle(
              color: Colors.grey.shade600,
              fontFamily: 'MuseoModerno',
            ),
          ),
        ),
        const Expanded(child: Divider(thickness: 1)),
      ],
    );
  }

  Widget _buildSocialConnect() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildSocialIconButton(
              icon: Image.asset(
                'assets/icons/apple.png',
                width: 24,
                height: 24,
              ),
              onPressed: () {},
            ),
            const SizedBox(width: 16),
            _buildSocialIconButton(
              icon: Image.asset(
                'assets/icons/facebook.png',
                width: 24,
                height: 24,
              ),
              onPressed: () {},
            ),
            const SizedBox(width: 16),
            _buildSocialIconButton(
              icon: Image.asset(
                'assets/icons/google.png',
                width: 24,
                height: 24,
              ),
              onPressed: () {},
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSocialIconButton({
    required Widget icon,
    required VoidCallback onPressed,
  }) {
    return Container(
      width: 56,
      height: 56,
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.3),
            blurRadius: 10,
            spreadRadius: 2,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: IconButton(
        icon: icon,
        onPressed: onPressed,
        padding: EdgeInsets.zero,
      ),
    );
  }

  Widget _buildSignUpPrompt() {
    return Center(
      child: TextButton(
        onPressed: () => Navigator.pushNamed(context, '/Login'),
        child: RichText(
          text: TextSpan(
            text: 'already have an account? ',
            style: TextStyle(color: Colors.grey, fontFamily: 'MuseoModerno'),
            children: [
              TextSpan(
                text: 'sign In',
                style: TextStyle(
                  decoration: TextDecoration.underline,
                  color: Colors.deepPurpleAccent,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'MuseoModerno',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
