import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'pancard.dart';

/// AadharScreen
/// - If you want to receive the verified aadhar number back, provide [onVerified]
class AadharScreen extends StatefulWidget {
  final void Function(String aadhar)? onVerified;
  const AadharScreen({super.key, this.onVerified});

  @override
  State<AadharScreen> createState() => _AadharScreenState();
}

class _AadharScreenState extends State<AadharScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _aadharController = TextEditingController();

  // OTP: 6 fields
  final List<TextEditingController> _otpControllers =
      List.generate(6, (_) => TextEditingController());
  final List<FocusNode> _otpFocus = List.generate(6, (_) => FocusNode());

  bool _otpSent = false;
  bool _isVerifying = false;
  bool _isResending = false;

  void _hideKeyboard() {
    FocusScope.of(context).unfocus();
  }

  @override
  void dispose() {
    _aadharController.dispose();
    for (final c in _otpControllers) {
      c.dispose();
    }
    for (final f in _otpFocus) {
      f.dispose();
    }
    super.dispose();
  }

  void _sendOtp() {
    _hideKeyboard(); // Hide keyboard before sending OTP
    if (!_formKey.currentState!.validate()) return;

    // Here you would call your backend to send OTP.
    // For demo, just set otpSent = true and focus first OTP field.
    setState(() {
      _otpSent = true;
    });

    Future.delayed(const Duration(milliseconds: 200), () {
      _otpFocus[0].requestFocus();
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('OTP sent to your registered mobile number')),
    );
  }

  void _onOtpChanged(int index, String value) {
    if (value.isEmpty) {
      // if deleted, move focus to previous
      if (index > 0) {
        _otpFocus[index - 1].requestFocus();
      }
    } else {
      // move to next if present
      if (index < _otpControllers.length - 1) {
        _otpFocus[index + 1].requestFocus();
      } else {
        // last field filled -> unfocus keyboard
        _otpFocus[index].unfocus();
      }
    }
    setState(() {});
  }

  bool get _isOtpComplete =>
      _otpControllers.every((c) => c.text.trim().isNotEmpty);

  void _verifyOtp() async {
    _hideKeyboard(); // Hide keyboard before verification
    if (!_isOtpComplete) return;

    setState(() {
      _isVerifying = true;
    });

    // Here you would verify OTP via backend.
    await Future.delayed(const Duration(milliseconds: 800)); // simulate

    // For demo assume OTP correct. Update user data or move to next step.
    final aadhar = _aadharController.text.trim();
    widget.onVerified?.call(aadhar);

    setState(() {
      _isVerifying = false;
    });

    // Navigate or show success
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Aadhar verified ✔️')),
    );

    Navigator.push(context, MaterialPageRoute(builder: (_) => const PANScreen()));
  }

  void _resendOtp() async {
    _hideKeyboard(); // Hide keyboard before resending OTP
    setState(() {
      _isResending = true;
    });

    // Simulate resend
    await Future.delayed(const Duration(milliseconds: 700));

    // clear otp fields
    for (final c in _otpControllers) {
      c.clear();
    }
    _otpFocus[0].requestFocus();

    setState(() {
      _isResending = false;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('OTP resent')),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Responsive max width - similar to CSS max-width: 400px / 360 etc
    final double maxCardWidth = 360;

    return GestureDetector(
      onTap: () {
        // Only hide keyboard when tapping outside of text fields
        final FocusScopeNode currentFocus = FocusScope.of(context);
        if (!currentFocus.hasPrimaryFocus && currentFocus.focusedChild != null) {
          currentFocus.focusedChild!.unfocus();
        }
      },
      behavior: HitTestBehavior.translucent,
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
                  padding: const EdgeInsets.symmetric(vertical: 28, horizontal: 20),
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
                    border: Border.all(color: Colors.white.withOpacity(0.16)),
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
                      // Back button inside top-left of card (aligned left)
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

                      const SizedBox(height: 6),

                      // Icon
                      Container(
                        margin: const EdgeInsets.only(bottom: 8),
                        child: const Text(
                          '🆔',
                          style: TextStyle(fontSize: 44),
                        ),
                      ),

                      // Header
                      Text(
                        'Verify Aadhar',
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontSize: 26,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Enter your 12-digit Aadhar number',
                        style: GoogleFonts.poppins(
                          color: const Color(0xFFFFE6E6),
                          fontSize: 14,
                        ),
                        textAlign: TextAlign.center,
                      ),

                      const SizedBox(height: 20),

                      // If OTP not sent: show Aadhar input + Send OTP
                      if (!_otpSent) ...[
                        Form(
                          key: _formKey,
                          child: Column(
                            children: [
                              // Aadhar input
                              GestureDetector(
                                onTap: () {
                                  // Allow keyboard to show when tapping on text field
                                },
                                child: TextFormField(
                                  controller: _aadharController,
                                  keyboardType: TextInputType.number,
                                  textInputAction: TextInputAction.done,
                                  inputFormatters: [
                                    FilteringTextInputFormatter.digitsOnly,
                                    LengthLimitingTextInputFormatter(12)
                                  ],
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 20,
                                    letterSpacing: 6,
                                  ),
                                  decoration: InputDecoration(
                                    hintText: 'XXXX XXXX XXXX',
                                    hintStyle: const TextStyle(
                                      color: Colors.white60,
                                      fontSize: 16,
                                    ),
                                    filled: true,
                                    fillColor: Colors.white.withOpacity(0.04),
                                    contentPadding: const EdgeInsets.symmetric(vertical: 18),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(12),
                                      borderSide: BorderSide.none,
                                    ),
                                  ),
                                  validator: (v) {
                                    if (v == null || v.trim().length != 12) {
                                      return 'Enter a valid 12-digit Aadhar';
                                    }
                                    return null;
                                  },
                                ),
                              ),

                              const SizedBox(height: 16),

                              // Info box
                              Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.04),
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(color: Colors.white.withOpacity(0.06)),
                                ),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Padding(
                                      padding: EdgeInsets.only(right: 10),
                                      child: Icon(Icons.lock_outline, color: Colors.white70, size: 20),
                                    ),
                                    Expanded(
                                      child: Text(
                                        'Your Aadhar details are encrypted and securely stored. We comply with all UIDAI regulations.',
                                        style: GoogleFonts.poppins(
                                          color: const Color(0xFFFFE6E6),
                                          fontSize: 13,
                                          height: 1.3,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              const SizedBox(height: 18),

                              // Send OTP button
                              SizedBox(
                                width: double.infinity,
                                height: 50,
                                child: ElevatedButton(
                                  onPressed: _sendOtp,
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: const Color(0xFF900603),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(14),
                                    ),
                                    elevation: 8,
                                    shadowColor: Colors.black.withOpacity(0.5),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: const [
                                      Text('Send OTP', style: TextStyle(color: Colors.white)),
                                      SizedBox(width: 8),
                                      Icon(Icons.arrow_forward, size: 18,color: Colors.white),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ] else ...[
                        // OTP container
                        Column(
                          children: [
                            Text(
                              'Enter 6-digit OTP sent to your registered mobile',
                              style: GoogleFonts.poppins(
                                color: const Color(0xFFFFE6E6),
                                fontSize: 14,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 14),

                            // OTP boxes
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: List.generate(6, (index) {
                                return GestureDetector(
                                  onTap: () {
                                    // Allow keyboard to show when tapping on OTP fields
                                    _otpFocus[index].requestFocus();
                                  },
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 6),
                                    child: SizedBox(
                                      width: 40,
                                      height: 48,
                                      child: TextField(
                                        controller: _otpControllers[index],
                                        focusNode: _otpFocus[index],
                                        autofocus: index == 0,
                                        keyboardType: TextInputType.number,
                                        textInputAction: index == 5 ? TextInputAction.done : TextInputAction.next,
                                        textAlign: TextAlign.center,
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 18,
                                          fontWeight: FontWeight.w600,
                                        ),
                                        inputFormatters: [
                                          FilteringTextInputFormatter.digitsOnly,
                                          LengthLimitingTextInputFormatter(1),
                                        ],
                                        decoration: InputDecoration(
                                          filled: true,
                                          fillColor: Colors.white.withOpacity(0.04),
                                          border: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(8),
                                            borderSide: BorderSide.none,
                                          ),
                                          contentPadding: const EdgeInsets.symmetric(vertical: 12), 
                                        ),
                                        onChanged: (val) => _onOtpChanged(index, val),
                                        onSubmitted: (_) {
                                          // if last and complete, try verify
                                          if (_isOtpComplete) {
                                            _verifyOtp();
                                          }
                                        },
                                      ),
                                    ),
                                  ),
                                );
                              }),
                            ),

                            const SizedBox(height: 18),

                            // Verify & Continue
                            SizedBox(
                              width: double.infinity,
                              height: 50,
                              child: ElevatedButton(
                                onPressed: _isOtpComplete && !_isVerifying ? _verifyOtp : null,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFF900603),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                  elevation: 8,
                                  shadowColor: Colors.black.withOpacity(0.5),
                                ),
                                child: _isVerifying
                                    ? const SizedBox(
                                        width: 18,
                                        height: 18,
                                        child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                                      )
                                    : Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: const [
                                          Text('Verify & Continue', style: TextStyle(color: Colors.white)),
                                          SizedBox(width: 8),
                                          Icon(Icons.arrow_forward, size: 18,color: Colors.white),
                                        ],
                                      ),
                              ),
                            ),

                            const SizedBox(height: 10),

                            // Resend
                            TextButton(
                              onPressed: _isResending ? null : _resendOtp,
                              child: _isResending
                                  ? const SizedBox(
                                      width: 16,
                                      height: 16,
                                      child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                                    )
                                  : Text(
                                      'Resend OTP',
                                      style: GoogleFonts.poppins(color: const Color(0xFFFFB3B3)),
                                    ),
                            ),
                          ],
                        ),
                      ],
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