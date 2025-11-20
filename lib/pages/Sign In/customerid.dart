import 'dart:math';
import 'package:flutter/material.dart';
import 'sign_in.dart';

class CustomerIDPage extends StatefulWidget {
  const CustomerIDPage({super.key});

  @override
  State<CustomerIDPage> createState() => _CustomerIDPageState();
}

class _CustomerIDPageState extends State<CustomerIDPage>
    with SingleTickerProviderStateMixin {
  String? tempCustomerId;
  late AnimationController _animationController;
  late Animation<double> _cardAnimation;
  late Animation<double> _logoAnimation;
  late Animation<double> _glowAnimation;

  @override
  void initState() {
    super.initState();
    _generateTempId();
    _initializeAnimations();
  }

  void _initializeAnimations() {
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );

    _cardAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: const Interval(0.0, 0.8, curve: Curves.ease),
    ));

    _logoAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: const Interval(0.2, 1.0, curve: Curves.elasticOut),
    ));

    _glowAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: const Interval(0.5, 1.0, curve: Curves.easeInOut),
    ));

    _animationController.forward();
  }

  void _generateTempId() {
    final random = Random();
    setState(() {
      tempCustomerId = "CUST${(10000000 + random.nextInt(90000000))}";
    });
  }

  void _handleBack() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const SignInPage()),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF900603), Color(0xFF0f172a), Color(0xFF900603)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(6),
              child: AnimatedBuilder(
                animation: _animationController,
                builder: (context, child) {
                  // Calculate pulse value for continuous animation
                  final pulseValue =
                      sin(_animationController.value * 2 * pi) * 0.5 + 0.5;

                  return Transform.translate(
                    offset: Offset(0, 20 * (1 - _cardAnimation.value)),
                    child: Opacity(
                      opacity: _cardAnimation.value,
                      child: Container(
                        width: double.infinity,
                        constraints: const BoxConstraints(maxWidth: 820),
                        padding: const EdgeInsets.symmetric(
                            vertical: 20, horizontal: 32),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [
                              Color(0xFF900603),
                              Color(0xFF0f172a),
                              Color(0xFF900603)
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(24),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.5),
                              blurRadius: 50,
                              offset: const Offset(0, 20),
                            ),
                          ],
                          border:
                              Border.all(color: Colors.white.withOpacity(0.2)),
                        ),
                        child: Column(
                          children: [
                            // Back Button
                            Align(
                              alignment: Alignment.topLeft,
                              child: TextButton.icon(
                                onPressed: _handleBack,
                                style: TextButton.styleFrom(
                                  foregroundColor: Colors.white,
                                  padding: EdgeInsets.zero,
                                ),
                                icon: const Icon(
                                    Icons.arrow_back_ios_new_rounded,
                                    size: 18),
                                label: const Text('Back'),
                              ),
                            ),

                            const SizedBox(height: 20),

                            // Logo
                            Transform.scale(
                              scale: _logoAnimation.value,
                              child: Container(
                                padding: const EdgeInsets.all(18),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFA41C1A),
                                  borderRadius: BorderRadius.circular(16),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.6),
                                      blurRadius: 25,
                                      offset: const Offset(0, 8),
                                    ),
                                  ],
                                ),
                                child: const Text(
                                  "🔒",
                                  style: TextStyle(
                                    fontSize: 42,
                                  ),
                                ),
                              ),
                            ),

                            const SizedBox(height: 24),

                            // Title
                            Text(
                              "Profile Under Verification",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 30,
                                fontWeight: FontWeight.bold,
                                height: 1.3,
                              ),
                              textAlign: TextAlign.center,
                            ),

                            const SizedBox(height: 10),

                            // Subtitle
                            Text(
                              "Your PAN and Aadhaar details have been submitted successfully.",
                              style: TextStyle(
                                color: const Color(0xFFFFE6E6),
                                fontSize: 16,
                              ),
                              textAlign: TextAlign.center,
                            ),

                            const SizedBox(height: 28),

                            // Notification Box with glow animation
                            AnimatedContainer(
                              duration: const Duration(milliseconds: 500),
                              curve: Curves.easeInOut,
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.05),
                                borderRadius: BorderRadius.circular(14),
                                border: Border.all(
                                    color: Colors.white.withOpacity(0.2)),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.white.withOpacity(
                                        0.1 * _glowAnimation.value),
                                    blurRadius: 15,
                                    spreadRadius: 2,
                                  ),
                                ],
                              ),
                              padding: const EdgeInsets.all(20),
                              margin: const EdgeInsets.only(bottom: 16),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  // Animated email icon
                                  Transform.scale(
                                    scale: 1.0 + 0.1 * pulseValue,
                                    child: const Text(
                                      "⏳",
                                      style: TextStyle(
                                        fontSize: 34,
                                      ),
                                    ),
                                  ),

                                  const SizedBox(width: 16),
                                  Expanded(
                                    child: Text.rich(
                                      TextSpan(
                                        text:
                                            "Our team is currently reviewing your documents. This process may take some time.\n\n",
                                        style: const TextStyle(
                                          color: Color(0xFFFFE6E6),
                                          fontSize: 15,
                                          height: 1.4,
                                        ),
                                        children: [
                                          const TextSpan(
                                            text: "Once your profile is ",
                                          ),
                                          TextSpan(
                                            text: "approved by the admin",
                                            style: const TextStyle(
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          const TextSpan(
                                            text:
                                                ", you'll receive an email with your ",
                                          ),
                                          TextSpan(
                                            text: "Customer ID",
                                            style: const TextStyle(
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          const TextSpan(
                                            text: " and a ",
                                          ),
                                          TextSpan(
                                            text: "Temporary Password",
                                            style: const TextStyle(
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          const TextSpan(
                                            text: " to log in to your account.",
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(height: 16),

                            // Info Section
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(16),
                              child: Text(
                                "Please check your inbox regularly. You will be able to access your Neobank account and complete your full KYC process after approval.",
                                style: TextStyle(
                                  color: const Color(0xFFFFE6E6),
                                  fontSize: 14,
                                  height: 1.4,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ),

                            const SizedBox(height: 28),

                            // Disabled Button
                            SizedBox(
                              width: double.infinity,
                              height: 56,
                              child: ElevatedButton(
                                onPressed: null,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFFA41C1A),
                                  disabledBackgroundColor:
                                      const Color(0xFFA41C1A),
                                  disabledForegroundColor:
                                      Colors.white, // 👈 EXACT FIX
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                  elevation: 0,
                                ),
                                child: const Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(Icons.lock_outline,
                                        size: 18,
                                        color: Colors.white), // 👈 Force white
                                    SizedBox(width: 8),
                                    Text(
                                      'Waiting for Admin Approval',
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                        color: Colors.white, // 👈 Force white
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),

                            const SizedBox(height: 24),

                            // Footer
                            Text.rich(
                              TextSpan(
                                text: "Powered by ",
                                style: const TextStyle(
                                  color: Color(0xFFFFCCCC),
                                  fontSize: 12,
                                ),
                                children: [
                                  TextSpan(
                                    text: "Stoic Neobank",
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const TextSpan(
                                    text: " • Secure Digital Banking",
                                  ),
                                ],
                              ),
                              textAlign: TextAlign.center,
                            ),

                            // Optional: Show temporary ID (for debugging)
                            if (tempCustomerId != null) ...[
                              const SizedBox(height: 20),
                              Text(
                                "Temp ID: $tempCustomerId",
                                style: const TextStyle(
                                  color: Colors.white54,
                                  fontSize: 12,
                                  fontStyle: FontStyle.italic,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}
