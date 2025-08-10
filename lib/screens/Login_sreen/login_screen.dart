import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;

  // Text styles with MuseoModerno (fallback to Google Fonts)
  TextStyle get _headerStyle {
    try {
      return const TextStyle(
        fontSize: 28,
        fontWeight: FontWeight.bold,
        fontFamily: 'MuseoModerno',
      );
    } catch (e) {
      return GoogleFonts.montserrat(fontSize: 28, fontWeight: FontWeight.bold);
    }
  }

  TextStyle get _subheaderStyle {
    try {
      return const TextStyle(
        fontSize: 16,
        color: Colors.grey,
        fontFamily: 'MuseoModerno',
      );
    } catch (e) {
      return GoogleFonts.montserrat(fontSize: 16, color: Colors.grey);
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 40),
              _buildHeader(),
              const SizedBox(height: 40),
              _buildTextField(
                label: 'Email',
                hintText: 'example@gmail.com',
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                validator:
                    (value) =>
                        value?.isEmpty ?? true
                            ? 'Please enter your email'
                            : null,
              ),
              const SizedBox(height: 20),
              _buildTextField(
                label: 'Password',
                hintText: 'enter your password',
                controller: _passwordController,
                obscureText: _obscurePassword,
                suffixIcon: IconButton(
                  icon: Icon(
                    _obscurePassword ? Icons.visibility_off : Icons.visibility,
                  ),
                  onPressed:
                      () =>
                          setState(() => _obscurePassword = !_obscurePassword),
                ),
                validator:
                    (value) =>
                        value?.isEmpty ?? true
                            ? 'Please enter your password'
                            : null,
              ),
              const SizedBox(height: 8),
              _buildForgotPassword(),
              const SizedBox(height: 20),
              _buildButton(
                text: 'Sign In',
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    // verify page
                    Navigator.pushNamed(context, '/Home');
                  }
                },
              ),
              const SizedBox(height: 24),
              _buildOrDivider(),
              const SizedBox(height: 24),
              _buildSocialConnect(),
              _buildSignUpPrompt(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Sign In', style: _headerStyle),
        const SizedBox(height: 8),
        Text('Hello! welcome back', style: _subheaderStyle),
      ],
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
          style: TextStyle(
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
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            suffixIcon: suffixIcon,
          ),
          keyboardType: keyboardType,
          validator: validator,
        ),
      ],
    );
  }

  Widget _buildForgotPassword() {
    return Align(
      alignment: Alignment.centerRight,
      child: TextButton(
        onPressed: () {
          // Option 1: Using named route
          Navigator.pushNamed(context, '/ForgetPassword');

          // Option 2: Pushing the widget directly
          // Navigator.push(
          //   context,
          //   MaterialPageRoute(builder: (context) => ForgetPassword()),
          // );
        },
        style: TextButton.styleFrom(
          padding: EdgeInsets.zero, // Remove default padding
          tapTargetSize: MaterialTapTargetSize.shrinkWrap, // Minimal tap target
        ),
        child: Text(
          'Forgot password?', // Capitalized first letter for better UX
          style: TextStyle(
            color:
                Colors.grey[600], // Slightly darker gray for better visibility
            decoration: TextDecoration.underline,
            fontFamily: 'MuseoModerno',
            fontSize: 14, // Explicit font size
            fontWeight: FontWeight.w500, // Slightly bolder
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
        onPressed: () => Navigator.pushNamed(context, '/Register'),
        child: RichText(
          text: TextSpan(
            text: 'don\'t have an account ',
            style: TextStyle(color: Colors.grey, fontFamily: 'MuseoModerno'),
            children: [
              TextSpan(
                text: 'sign up',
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

  Widget _buildButton({required String text, required VoidCallback onPressed}) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            Color.fromARGB(255, 197, 135, 255), // More vibrant purple
            Color.fromARGB(255, 114, 9, 219), // More vibrant indigo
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
