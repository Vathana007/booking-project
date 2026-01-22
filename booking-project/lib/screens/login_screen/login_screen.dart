import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import '../../data/services/api_service.dart';
import '../../core/widgets/custom_button/custom_button.dart';
import '../../core/widgets/custom_text_field/custom_text_field.dart';
import '../../core/theme/app_colors.dart';
import 'package:google_sign_in/google_sign_in.dart';
import '../../data/services/auth_storage_service.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final ApiService _apiService = ApiService();
  final GoogleSignIn _googleSignIn = GoogleSignIn();
  final AuthStorageService _authStorage = AuthStorageService();

  bool _isLoading = false;
  String? _error;

  void _handleLogin() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isLoading = true;
      _error = null;
    });

    final credentials = {
      'email': _emailController.text.trim(),
      'password': _passwordController.text,
    };

    try {
      final response = await _apiService.loginUser(credentials);
      if (response.statusCode == 200) {
        // Parse response and save token
        final Map<String, dynamic> data = jsonDecode(response.body);
        final String token = data['token'];
        final Map<String, dynamic> user = data['user'];

        // Save to storage
        await _authStorage.saveAuthData(token, user);

        // Navigate to home
        Navigator.pushReplacementNamed(context, '/home');
      } else {
        String errorMsg = 'Login failed';
        try {
          final Map<String, dynamic> body = jsonDecode(response.body);
          if (body['errors'] != null &&
              body['errors'] is List &&
              body['errors'].isNotEmpty) {
            errorMsg = body['errors'][0].toString();
          }
        } catch (_) {}
        setState(() {
          _error = errorMsg;
        });
      }
    } catch (e) {
      setState(() {
        _error = 'An error occurred: $e';
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<void> _handleGoogleSignIn() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });
    try {
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
      if (googleUser == null) {
        setState(() {
          _isLoading = false;
        });
        return;
      }
      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;

      final accessToken = googleAuth.accessToken;

      if (accessToken == null) {
        setState(() {
          _error = 'Failed to get access token';
          _isLoading = false;
        });
        return;
      }

      final response = await http.post(
        Uri.parse('http://127.0.0.1:3000/api/v1/google_login'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'access_token': accessToken}),
      );

      if (response.statusCode == 200) {
        // Parse response and save token
        final Map<String, dynamic> data = jsonDecode(response.body);
        final String token = data['token'];
        final Map<String, dynamic> user = data['user'];

        // Save to storage
        await _authStorage.saveAuthData(token, user);

        // Navigate to home
        Navigator.pushReplacementNamed(context, '/home');
      } else {
        String errorMsg = 'Google login failed';
        try {
          final Map<String, dynamic> body = jsonDecode(response.body);
          if (body['errors'] != null &&
              body['errors'] is List &&
              body['errors'].isNotEmpty) {
            errorMsg = body['errors'][0].toString();
          }
        } catch (_) {}
        setState(() {
          _error = errorMsg;
        });
      }
    } catch (e) {
      setState(() {
        _error = 'Google sign-in failed: $e';
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 255, 255, 255),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 40),
              Center(child: Image.asset('assets/logo.png', height: 60)),
              const SizedBox(height: 24),
              _authCard(
                title: 'Sign in Your Account',
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      CustomTextField(
                        controller: _emailController,
                        label: 'Enter Your Email',
                        icon: Icons.email,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Enter your email';
                          }
                          final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+');
                          if (!emailRegex.hasMatch(value)) {
                            return 'Enter a valid email';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),
                      CustomTextField(
                        controller: _passwordController,
                        label: 'Enter Your Password',
                        icon: Icons.lock,
                        obscureText: true,
                        validator: (value) => value == null || value.isEmpty
                            ? 'Enter your password'
                            : null,
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          const Icon(
                            Icons.check_circle,
                            color: AppColors.primaryBlue,
                            size: 18,
                          ),
                          const SizedBox(width: 6),
                          const Text('Remember me'),
                          const Spacer(),
                          TextButton(
                            onPressed: () {
                              Navigator.pushNamed(context, '/forgot_password');
                            },
                            child: const Text(
                              'Forgot Password?',
                              style: TextStyle(color: AppColors.accentOrange),
                            ),
                          ),
                        ],
                      ),
                      if (_error != null) ...[
                        const SizedBox(height: 12),
                        Text(
                          _error!,
                          style: const TextStyle(color: Colors.red),
                        ),
                      ],
                      const SizedBox(height: 16),
                      CustomButton(
                        text: _isLoading ? 'Signing In...' : 'Sign In',
                        onPressed: _isLoading ? () {} : _handleLogin,
                        enabled: !_isLoading,
                      ),
                      const SizedBox(height: 20),
                      const Text('Or sign in with'),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _socialIcon(
                            'assets/google.png',
                            onTap: _handleGoogleSignIn,
                          ),
                          _socialIcon('assets/facebook.png'),
                          _socialIcon('assets/apple.png'),
                        ],
                      ),
                      const SizedBox(height: 16),
                      TextButton(
                        onPressed: () =>
                            Navigator.pushNamed(context, '/register'),
                        child: const Text(
                          "Don't have an account? Sign Up",
                          style: TextStyle(color: AppColors.accentOrange),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Widget _authCard({required String title, required Widget child}) {
  return Card(
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    elevation: 4,
    child: Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          child,
        ],
      ),
    ),
  );
}

Widget _socialIcon(String assetPath, {VoidCallback? onTap}) {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 8),
    child: InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Image.asset(assetPath, height: 32),
    ),
  );
}
