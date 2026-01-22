import 'package:flutter/material.dart';
import '../../data/services/api_service.dart';
import '../../core/widgets/custom_button/custom_button.dart';
import '../../core/widgets/custom_text_field/custom_text_field.dart';
import '../../core/theme/app_colors.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final TextEditingController _emailController = TextEditingController();
  final ApiService _apiService = ApiService();
  bool _isLoading = false;
  String? _message;

  void _handleForgotPassword() async {
    setState(() {
      _isLoading = true;
      _message = null;
    });

    final response = await _apiService.forgotPassword(_emailController.text.trim());
    if (response.statusCode == 200) {
      setState(() {
        _message = "Check your email for reset instructions.";
      });
    } else {
      setState(() {
        _message = "Email not found or error occurred.";
      });
    }
    setState(() {
      _isLoading = false;
    });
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
                title: 'Forgot Password',
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Enter your email address and we'll send you instructions to reset your password.",
                      style: TextStyle(fontSize: 15, color: AppColors.textDark),
                    ),
                    const SizedBox(height: 24),
                    CustomTextField(
                      controller: _emailController,
                      label: "Email Address",
                      icon: Icons.email,
                    ),
                    const SizedBox(height: 24),
                    CustomButton(
                      text: _isLoading ? "Sending..." : "Send Reset Link",
                      onPressed: _isLoading ? () {} : _handleForgotPassword,
                      enabled: !_isLoading,
                    ),
                    if (_message != null) ...[
                      const SizedBox(height: 20),
                      Text(
                        _message!,
                        style: TextStyle(
                          color: _message!.contains("Check your email")
                              ? Colors.green
                              : Colors.red,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                    const SizedBox(height: 8),
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text(
                        "Back to Login",
                        style: TextStyle(color: AppColors.accentOrange),
                      ),
                    ),
                  ],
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