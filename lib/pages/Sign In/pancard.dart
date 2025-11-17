import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'accounttype.dart';

class PANScreen extends StatefulWidget {
  const PANScreen({super.key});

  @override
  State<PANScreen> createState() => _PANScreenState();
}

class _PANScreenState extends State<PANScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _panController = TextEditingController();

  void _hideKeyboard() {
    FocusScope.of(context).unfocus();
  }

  @override
  void dispose() {
    _panController.dispose();
    super.dispose();
  }

  void _verifyPan() {
    _hideKeyboard(); // Hide keyboard before verification
    if (!_formKey.currentState!.validate()) return;

    final pan = _panController.text.toUpperCase();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('PAN Verified: $pan'),
        backgroundColor: Colors.green.shade700,
      ),
    );

    // Example: Navigate to next page (account type)
     Navigator.push(context, MaterialPageRoute(builder: (_) => const AccountTypeScreen()));
  }

  @override
  Widget build(BuildContext context) {
    final double maxCardWidth = 340;

    return GestureDetector(
      onTap: _hideKeyboard,
      behavior: HitTestBehavior.opaque,
      child: Scaffold(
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
                padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 12),
                child: Container(
                  width: double.infinity,
                  constraints: BoxConstraints(maxWidth: maxCardWidth),
                  padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 24),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(22),
                    gradient: LinearGradient(
                      colors: [
                        const Color(0xFF900603).withOpacity(0.92),
                        const Color(0xFF0f172a).withOpacity(0.92),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    border: Border.all(color: Colors.white.withOpacity(0.15)),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.5),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // 🔙 Back Button inside card
                      Align(
                        alignment: Alignment.topLeft,
                        child: TextButton.icon(
                          style: TextButton.styleFrom(
                            foregroundColor: Colors.white,
                            padding: EdgeInsets.zero,
                            minimumSize: const Size(36, 36),
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                          onPressed: () {
                            _hideKeyboard(); // Hide keyboard before navigation
                            Navigator.of(context).maybePop();
                          },
                          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 18),
                          label: const Text('Back', style: TextStyle(fontSize: 14)),
                        ),
                      ),

                      const SizedBox(height: 8),

                      // 📄 Icon
                      const Text(
                        "📄",
                        style: TextStyle(fontSize: 48),
                      ),
                      const SizedBox(height: 10),

                      // Title
                      Text(
                        "Verify PAN",
                        style: GoogleFonts.poppins(
                          fontSize: 26,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        "Enter your PAN card number",
                        style: GoogleFonts.poppins(
                          color: const Color(0xFFFFE6E6),
                          fontSize: 14,
                        ),
                        textAlign: TextAlign.center,
                      ),

                      const SizedBox(height: 26),

                      // 🔤 Form
                      Form(
                        key: _formKey,
                        child: Column(
                          children: [
                            TextFormField(
                              controller: _panController,
                              textAlign: TextAlign.center,
                              textCapitalization: TextCapitalization.characters,
                              textInputAction: TextInputAction.done,
                              inputFormatters: [
                                FilteringTextInputFormatter.allow(RegExp(r'[A-Za-z0-9]')),
                                LengthLimitingTextInputFormatter(10),
                                UpperCaseTextFormatter(), // Custom Formatter
                              ],
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                letterSpacing: 2,
                                fontWeight: FontWeight.w600,
                              ),
                              decoration: InputDecoration(
                                hintText: 'ABCDE1234F',
                                hintStyle: const TextStyle(
                                  color: Colors.white60,
                                  letterSpacing: 2,
                                ),
                                filled: true,
                                fillColor: Colors.white.withOpacity(0.05),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: BorderSide.none,
                                ),
                                contentPadding:
                                    const EdgeInsets.symmetric(vertical: 16, horizontal: 14),
                              ),
                              validator: (v) {
                                if (v == null || v.isEmpty) {
                                  return "Please enter your PAN";
                                }
                                final regex = RegExp(r'^[A-Z]{5}[0-9]{4}[A-Z]{1}$');
                                if (!regex.hasMatch(v)) {
                                  return "Invalid PAN format";
                                }
                                return null;
                              },
                              onFieldSubmitted: (_) {
                                _verifyPan(); // Auto verify when done is pressed
                              },
                            ),
                            const SizedBox(height: 8),
                            Text(
                              "Format: 5 letters, 4 numbers, 1 letter",
                              style: GoogleFonts.poppins(
                                fontSize: 12,
                                color: const Color(0xFFFFCCCC),
                              ),
                              textAlign: TextAlign.center,
                            ),

                            const SizedBox(height: 22),

                            // ℹ️ Info Box
                            Container(
                              padding: const EdgeInsets.all(14),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.05),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: Colors.white.withOpacity(0.1)),
                              ),
                              child: Text(
                                "We'll verify your PAN details with Income Tax Department records.",
                                style: GoogleFonts.poppins(
                                  color: const Color(0xFFFFE6E6),
                                  fontSize: 14,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ),

                            const SizedBox(height: 26),

                            // ✅ Verify Button
                            SizedBox(
                              width: double.infinity,
                              height: 50,
                              child: ElevatedButton(
                                onPressed: _verifyPan,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFF900603),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                  elevation: 8,
                                  shadowColor: Colors.black.withOpacity(0.4),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: const [
                                    Text(
                                      "Verify PAN",
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                        color: Colors.white,
                                      ),
                                    ),
                                    SizedBox(width: 8),
                                    Icon(Icons.arrow_forward, color: Colors.white, size: 18),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// 🔠 Custom input formatter for uppercase conversion
class UpperCaseTextFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    return newValue.copyWith(text: newValue.text.toUpperCase());
  }
}