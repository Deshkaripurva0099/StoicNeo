import 'dart:math';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import 'package:signature/signature.dart';
import 'sign_in.dart';

class UpdateKYC33 extends StatefulWidget {
  final String customerId;
  final Function()? onComplete;

  const UpdateKYC33({super.key, required this.customerId, this.onComplete});

  @override
  State<UpdateKYC33> createState() => _UpdateKYC33State();
}

class _UpdateKYC33State extends State<UpdateKYC33> {
  int _step = 1;
  String _customerId = "";
  String _verificationAnswer = "";
  String _otp = "";
  File? _photo;
  bool _showWebcam = true;
  String? _videoURL;
  String _error = "";
  bool _success = false;
  int _captchaNum1 = 0;
  int _captchaNum2 = 0;
  bool _isRecording = false;

  // Camera variables
  CameraController? _cameraController;
  late List<CameraDescription> _cameras;
  bool _isCameraInitialized = false;
  bool _showVideoCamera = false;

  // Signature variables with version 6.3.0
  final SignatureController _signatureController = SignatureController(
    penStrokeWidth: 3,
    penColor: Colors.white,
    exportBackgroundColor: Colors.transparent,
    onDrawStart: () => debugPrint('Signature drawing started'),
    onDrawEnd: () => debugPrint('Signature drawing ended'),
  );

  @override
  void initState() {
    super.initState();
    _customerId = widget.customerId;
    _generateCaptcha();
    _initializeCamera();
  }

  Future<void> _initializeCamera() async {
    try {
      _cameras = await availableCameras();
      _cameraController = CameraController(
        _cameras.first,
        ResolutionPreset.medium,
      );
      await _cameraController!.initialize();
      setState(() {
        _isCameraInitialized = true;
      });
    } catch (e) {
      debugPrint('Error initializing camera: $e');
    }
  }

  @override
  void dispose() {
    _cameraController?.dispose();
    _signatureController.dispose();
    super.dispose();
  }

  void _generateCaptcha() {
    setState(() {
      _captchaNum1 = Random().nextInt(10) + 1;
      _captchaNum2 = Random().nextInt(10) + 1;
    });
  }

  void _handleStep1Submit() {
    if (_customerId.isEmpty) {
      setState(() => _error = "Please enter your Customer ID.");
      return;
    }

    if (_customerId != widget.customerId) {
      setState(() => _error =
          "Invalid Customer ID. Use the ID generated on Customer ID page.");
      return;
    }

    if (int.tryParse(_verificationAnswer) != _captchaNum1 * _captchaNum2) {
      setState(() => _error = "Captcha answer is incorrect.");
      _generateCaptcha();
      _verificationAnswer = "";
      return;
    }

    setState(() {
      _error = "";
      _step = 2;
    });
  }

  void _handleStep2Submit() {
    if (_otp != "123456") {
      setState(() => _error = "Incorrect OTP.");
      return;
    }

    setState(() {
      _error = "";
      _step = 3;
      _showVideoCamera = true; // Enable camera for video KYC
    });
  }

  void _handleStartRecording() {
    setState(() => _isRecording = true);

    Future.delayed(const Duration(seconds: 3), () {
      setState(() {
        _isRecording = false;
        _videoURL = "sample-video.mp4";
        _step = 4;
        _showVideoCamera = false; // Turn off camera after recording
      });
    });
  }

  Future<void> _capturePhoto() async {
    if (_cameraController != null && _cameraController!.value.isInitialized) {
      try {
        final XFile file = await _cameraController!.takePicture();
        setState(() {
          _photo = File(file.path);
          _showWebcam = false;
        });
      } catch (e) {
        debugPrint('Error capturing photo: $e');
        // Fallback to simulated photo
        setState(() {
          _photo = File("captured_photo.jpg");
          _showWebcam = false;
        });
      }
    } else {
      // Camera not available, use simulation
      setState(() {
        _photo = File("captured_photo.jpg");
        _showWebcam = false;
      });
    }
  }

  bool get isSignatureValid => !_signatureController.isEmpty;

  void _handleFinalSubmit() {
    if (_photo == null) {
      setState(() => _error = "Please capture a photo.");
      return;
    }

    if (!isSignatureValid) {
      setState(() => _error = "Please draw your signature.");
      return;
    }

    setState(() {
      _error = "";
      _success = true;
    });
  }

  void _handleBack() {
    if (_step == 1) {
      Navigator.pop(context);
    } else {
      setState(() {
        _step--;
        if (_step == 3) {
          _showVideoCamera = true; // Keep camera on when going back to step 3
        } else {
          _showVideoCamera = false; // Turn off camera for other steps
        }
      });
    }
  }

  void _resendOTP() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("OTP resent: 123456")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
        behavior: HitTestBehavior.translucent,
        onTap: () => FocusScope.of(context).unfocus(),
        child: Scaffold(
          body: Container(
            width: double.infinity,
            height: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFF900603),
                  Color(0xFF0f172a),
                  Color(0xFF900603)
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: SafeArea(
              child: Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      child: Container(
                        width: double.infinity,
                        constraints: const BoxConstraints(maxWidth: 500),
                        margin: const EdgeInsets.symmetric(vertical: 20),
                        padding: const EdgeInsets.all(32),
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
                          boxShadow: const [
                            BoxShadow(
                              color: Colors.black54,
                              blurRadius: 20,
                              offset: Offset(0, 10),
                            ),
                          ],
                          border:
                              Border.all(color: Colors.white.withOpacity(0.2)),
                        ),
                        child: Column(
                          children: [
                            // Back button at top left inside the card - without border
                            Align(
                              alignment: Alignment.topLeft,
                              child: Container(
                                margin: const EdgeInsets.only(bottom: 20),
                                child: TextButton.icon(
                                  onPressed: _handleBack,
                                  icon: const Icon(
                                      Icons.arrow_back_ios_new_rounded,
                                      size: 18,
                                      color: Colors.white),
                                  label: const Text('Back',
                                      style: TextStyle(
                                          fontSize: 14, color: Colors.white)),
                                  style: TextButton.styleFrom(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 8, vertical: 8),
                                    backgroundColor: Colors.transparent,
                                    foregroundColor: Colors.white,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                  ),
                                ),
                              ),
                            ),

                            const Column(
                              children: [
                                Text(
                                  "KYC",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 32,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                SizedBox(height: 8),
                                Text(
                                  "Complete your verification in four simple steps",
                                  style: TextStyle(
                                    color: Color(0xFFFFE6E6),
                                    fontSize: 16,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ],
                            ),

                            const SizedBox(height: 32),

                            _buildProgressBar(),

                            const SizedBox(height: 24),

                            if (!_success)
                              _buildCurrentStep()
                            else
                              _buildSuccessStep(),

                            const SizedBox(height: 20),

                            const Text(
                              "Regulated by RBI • Deposits insured up to ₹5,00,000",
                              style: TextStyle(
                                color: Color(0xFFFFB3B3),
                                fontSize: 12,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ));
  }

  Widget _buildProgressBar() {
    return Row(
      children: List.generate(4, (index) {
        final stepNumber = index + 1;
        return Expanded(
          child: Container(
            height: 6,
            margin: EdgeInsets.symmetric(horizontal: 4),
            decoration: BoxDecoration(
              color: _step >= stepNumber
                  ? const Color(0xFFFF4D4D)
                  : Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(3),
            ),
          ),
        );
      }),
    );
  }

  Widget _buildCurrentStep() {
    switch (_step) {
      case 1:
        return _buildStep1();
      case 2:
        return _buildStep2();
      case 3:
        return _buildStep3();
      case 4:
        return _buildStep4();
      default:
        return _buildStep1();
    }
  }

  Widget _buildStep1() {
    return Column(
      children: [
        const Text(
          "Step 1: Verify Customer ID",
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 20),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.05),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.white.withOpacity(0.2)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Your Customer ID:",
                style: TextStyle(
                  color: Color(0xFFFFB3B3),
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                widget.customerId,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        Text(
          "Solve: $_captchaNum1 × $_captchaNum2 = ?",
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 12),
        TextField(
          onChanged: (value) => setState(() => _verificationAnswer = value),
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
            hintText: "Enter captcha answer",
            hintStyle: TextStyle(color: Colors.white70),
            filled: true,
            fillColor: Colors.white10,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(12)),
              borderSide: BorderSide(color: Colors.white30),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(12)),
              borderSide: BorderSide(color: Color(0xFFFF9999)),
            ),
            contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          ),
          style: const TextStyle(color: Colors.white),
        ),
        if (_error.isNotEmpty) ...[
          const SizedBox(height: 16),
          Text(
            _error,
            style: const TextStyle(
              color: Color(0xFFFF6666),
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
        const SizedBox(height: 24),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: _handleStep1Submit,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF900603),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              elevation: 8,
              shadowColor: Colors.red.withOpacity(0.5),
            ),
            child: const Text(
              "Verify & Send OTP",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildStep2() {
    return Column(
      children: [
        const Text(
          "Step 2: Enter OTP",
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 20),
        SizedBox(
          width: 200,
          child: TextField(
            onChanged: (value) => setState(() => _otp = value),
            keyboardType: TextInputType.number,
            textAlign: TextAlign.center,
            maxLength: 6,
            decoration: const InputDecoration(
              hintText: "Enter OTP",
              hintStyle: TextStyle(color: Colors.white70),
              filled: true,
              fillColor: Colors.white10,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(12)),
                borderSide: BorderSide(color: Colors.white30),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(12)),
                borderSide: BorderSide(color: Color(0xFFFF9999)),
              ),
              contentPadding:
                  EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              counterText: "",
            ),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
              letterSpacing: 8,
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          "Use OTP: 123456",
          style: TextStyle(
            color: Colors.white.withOpacity(0.7),
            fontSize: 12,
          ),
        ),
        if (_error.isNotEmpty) ...[
          const SizedBox(height: 16),
          Text(
            _error,
            style: const TextStyle(
              color: Color(0xFFFF6666),
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: ElevatedButton(
                onPressed: _resendOTP,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white10,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text("Resend OTP"),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: _handleStep2Submit,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF900603),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              elevation: 8,
              shadowColor: Colors.red.withOpacity(0.5),
            ),
            child: const Text(
              "Verify OTP",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildStep3() {
    return Column(
      children: [
        const Text(
          "Step 3: Video KYC",
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 20),
        if (_isRecording) ...[
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 12,
                height: 12,
                decoration: const BoxDecoration(
                  color: Colors.red,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 10),
              const Text(
                "Recording in progress...",
                style: TextStyle(color: Colors.white),
              ),
            ],
          ),
          const SizedBox(height: 16),
        ],
        Container(
          width: double.infinity,
          height: 200,
          decoration: BoxDecoration(
            color: Colors.black,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.white.withOpacity(0.1)),
          ),
          child: _showVideoCamera && _isCameraInitialized
              ? _buildCameraPreview() // Show live camera feed
              : _videoURL != null
                  ? ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: const Icon(Icons.play_circle_fill,
                          color: Colors.white, size: 50),
                    )
                  : const Icon(Icons.videocam, color: Colors.white54, size: 50),
        ),
        const SizedBox(height: 20),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.05),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.white.withOpacity(0.1)),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Instructions:",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 8),
              _InstructionItem(
                  text: "Ensure good lighting and clear background"),
              _InstructionItem(text: "Hold your PAN card next to your face"),
              _InstructionItem(
                  text: "Say \"I agree to open an account with NeoBank\""),
            ],
          ),
        ),
        const SizedBox(height: 24),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: _isRecording ? null : _handleStartRecording,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF900603),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              elevation: 8,
              shadowColor: Colors.red.withOpacity(0.5),
            ),
            child: Text(
              _isRecording ? "Recording..." : "Start Recording",
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildStep4() {
    return Column(
      children: [
        const Text(
          "Step 4: Capture Photo & Signature",
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 20),

        const Text(
          "Take Photo:",
          style: TextStyle(color: Colors.white, fontSize: 16),
        ),
        const SizedBox(height: 8),

        Container(
          width: double.infinity,
          height: 200,
          decoration: BoxDecoration(
            color: Colors.black,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.white.withOpacity(0.1)),
          ),
          child: _showWebcam ? _buildCameraPreview() : _buildCapturedPhoto(),
        ),

        const SizedBox(height: 16),

        if (_showWebcam) ...[
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _capturePhoto,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF900603),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text("Capture Photo"),
            ),
          ),
          const SizedBox(height: 20),
        ] else ...[
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: () {
                setState(() {
                  _showWebcam = true;
                  _photo = null;
                });
              },
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.white,
                side: const BorderSide(color: Colors.white),
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text("Retake Photo"),
            ),
          ),
          const SizedBox(height: 20),
        ],

        const Text(
          "Draw Signature:",
          style: TextStyle(color: Colors.white, fontSize: 16),
        ),
        const SizedBox(height: 8),

        Container(
          width: double.infinity,
          height: 150,
          decoration: BoxDecoration(
            color: Colors.white10,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.white.withOpacity(0.1)),
          ),
          child: Signature(
            controller: _signatureController,
            height: 150,
            backgroundColor: Colors.transparent,
          ),
        ),

        const SizedBox(height: 8),

        // Only Clear Signature button remains
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () {
              _signatureController.clear();
              setState(() {});
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white10,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text("Clear Signature"),
          ),
        ),

        if (_error.isNotEmpty) ...[
          const SizedBox(height: 16),
          Text(
            _error,
            style: const TextStyle(
              color: Color(0xFFFF6666),
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],

        const SizedBox(height: 24),

        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: _handleFinalSubmit,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF900603),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              elevation: 8,
              shadowColor: Colors.red.withOpacity(0.5),
            ),
            child: const Text(
              "Submit KYC",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCameraPreview() {
    if (_isCameraInitialized && _cameraController != null) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: CameraPreview(_cameraController!),
      );
    } else {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.camera_alt, color: Colors.white54, size: 50),
            SizedBox(height: 8),
            Text(
              "Initializing Camera...",
              style: TextStyle(color: Colors.white54),
            ),
          ],
        ),
      );
    }
  }

  Widget _buildCapturedPhoto() {
    if (_photo != null && _photo!.path != "captured_photo.jpg") {
      return ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Image.file(
          _photo!,
          fit: BoxFit.cover,
          width: double.infinity,
          height: 200,
        ),
      );
    } else {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.photo_camera, color: Colors.white, size: 50),
            SizedBox(height: 8),
            Text(
              "Photo Captured",
              style: TextStyle(color: Colors.white),
            ),
          ],
        ),
      );
    }
  }

  Widget _buildSuccessStep() {
    return Column(
      children: [
        const Icon(Icons.check_circle, color: Colors.green, size: 60),
        const SizedBox(height: 20),
        const Text(
          "✅ KYC Completed Successfully!",
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 16),
        const Text(
          "Your details have been submitted and are being verified.\nYour account will be active within 6 hours.",
          style: TextStyle(
            color: Colors.white70,
            fontSize: 16,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 24),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(
                  builder: (_) => const SignInPage(),
                ),
                (route) => false,
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF900603),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            child: const Text(
              "Finish & Continue to Sign In",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _InstructionItem extends StatelessWidget {
  final String text;

  const _InstructionItem({required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "•",
              style: TextStyle(
                color: Color(0xFF900603),
                fontSize: 16,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                text,
                style: const TextStyle(
                  color: Color(0xFFFFE6E6),
                  fontSize: 14,
                ),
              ),
            ),
          ],
        ));
  }
}
