import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/gestures.dart';
import 'package:neobank/pages/Money/dashboard.dart';

import 'sign_up.dart';

class SignInPage extends StatefulWidget {
  const SignInPage({super.key});

  @override
  State<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage> {
  final TextEditingController _customerIdController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  String? errorMessage;

  final demoCustomerId = "custm123456";
  final demoPassword = "User123";

  void _hideKeyboard() {
    FocusScope.of(context).unfocus();
  }

  void _navigateToDashboard() {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => const DashboardPage()),
      (route) => false, // Remove all previous routes
    );
  }

  void handleSignIn() {
    _hideKeyboard(); // Hide keyboard before sign in
    final id = _customerIdController.text.trim();
    final password = _passwordController.text.trim();

    setState(() => errorMessage = null);

    if (id.isEmpty || password.isEmpty) {
      setState(
          () => errorMessage = "Please fill in both Customer ID and Password.");
      return;
    }

    if (password.length < 6) {
      setState(
          () => errorMessage = "Password must be at least 6 characters long.");
      return;
    }

    if (id == demoCustomerId && password == demoPassword) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Login successful ✅")),
      );

      // ✅ Navigate to Dashboard after successful login
      _navigateToDashboard();
    } else {
      setState(() =>
          errorMessage = "Invalid Customer ID or Password. Please try again.");
    }
  }

  void handleBack() {
    _hideKeyboard(); // Hide keyboard before navigation
    Navigator.pop(context); // Back to previous screen
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _hideKeyboard,
      behavior: HitTestBehavior.opaque,
      child: Scaffold(
        body: Container(
          width: double.infinity,
          height: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF900603), Color(0xFF0f172a), Color(0xFF900603)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Center(
            child: SingleChildScrollView(
              child: Stack(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                        vertical: 40, horizontal: 32),
                    width: double.infinity,
                    constraints: const BoxConstraints(maxWidth: 400),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(24),
                      gradient: LinearGradient(
                        colors: [
                          const Color(0xFF900603).withOpacity(0.9),
                          const Color(0xFF0f172a).withOpacity(0.9),
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      border: Border.all(color: Colors.white.withOpacity(0.2)),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.5),
                          blurRadius: 25,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // 🔶 Logo
                        Container(
                          width: 70,
                          height: 70,
                          decoration: BoxDecoration(
                            color: const Color(0xFF900603),
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.6),
                                blurRadius: 20,
                              ),
                            ],
                          ),
                          child: const Center(
                            child: Text(
                              "N",
                              style: TextStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 32),

                        Text(
                          "Sign In",
                          style: GoogleFonts.poppins(
                            color: Colors.white,
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 24),

                        // 🔶 Input Fields
                        _buildTextField(
                          controller: _customerIdController,
                          hint: "Customer ID",
                          obscure: false,
                          textInputAction: TextInputAction.next,
                        ),
                        const SizedBox(height: 12),
                        _buildTextField(
                          controller: _passwordController,
                          hint: "Password",
                          obscure: true,
                          textInputAction: TextInputAction.done,
                        ),

                        if (errorMessage != null) ...[
                          const SizedBox(height: 10),
                          Text(
                            errorMessage!,
                            style: const TextStyle(
                              color: Color(0xFFFF5757),
                              fontSize: 14,
                            ),
                          ),
                        ],

                        const SizedBox(height: 20),

                        // 🔶 Sign In Button
                        SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: ElevatedButton(
                            onPressed: handleSignIn,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF900603),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                              elevation: 8,
                              shadowColor: Colors.black.withOpacity(0.4),
                            ),
                            child: const Text(
                              "Sign In",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 18),

                        // 🔶 Sign Up link
                        RichText(
                          text: TextSpan(
                            children: [
                              const TextSpan(
                                text: "Don't have an account? ",
                                style: TextStyle(
                                    color: Colors.white70, fontSize: 14),
                              ),
                              TextSpan(
                                text: "Sign Up",
                                style: const TextStyle(
                                  color: Color(0xFFFFB3B3),
                                  fontWeight: FontWeight.w600,
                                  fontSize: 14,
                                ),
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () {
                                    _hideKeyboard(); // Hide keyboard before navigation
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) =>
                                              const SignUpPage()),
                                    );
                                  },
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 12),

                        // 🔶 Forgot Password
                        TextButton(
                          onPressed: () {
                            _hideKeyboard(); // Hide keyboard before action
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                  "Password reset link sent to your registered email!",
                                ),
                              ),
                            );
                          },
                          child: const Text(
                            "Forgot Password?",
                            style: TextStyle(color: Colors.white70),
                          ),
                        ),

                        const SizedBox(height: 16),

                        // 🔶 Demo info text
                        const Text(
                          "Use custm123456 / User123 for demo login",
                          style: TextStyle(
                            color: Color(0xFFCCCCCC),
                            fontSize: 13,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),

                  // 🔶 Back Button
                  Positioned(
                    top: 15,
                    left: 10,
                    child: IconButton(
                      onPressed: handleBack,
                      icon: const Icon(Icons.arrow_back_ios_new_rounded,
                          color: Colors.white, size: 20),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
    required bool obscure,
    required TextInputAction textInputAction,
  }) {
    return TextField(
      controller: controller,
      obscureText: obscure,
      textInputAction: textInputAction,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Color(0xFFBBBBBB)),
        filled: true,
        fillColor: const Color(0xFF2A2A2A),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 15, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
      onSubmitted: (_) {
        if (textInputAction == TextInputAction.done) {
          handleSignIn(); // Auto submit when done is pressed
        }
      },
    );
  }
}
