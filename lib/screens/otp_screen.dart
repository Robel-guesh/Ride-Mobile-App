import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter/services.dart';
import 'package:nyatrideapp/controllers/driver_controller.dart';
import '../services/auth_service.dart';

class OtpScreen extends StatefulWidget {
  const OtpScreen({super.key});

  @override
  _OtpScreenState createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  static const int otpLength = 6;
  final AuthService _authService = AuthService();
  final driverController = Get.find<DriverController>();
  final List<TextEditingController> _controllers = List.generate(
    otpLength,
    (_) => TextEditingController(),
  );
  final List<FocusNode> _focusNodes = List.generate(
    otpLength,
    (_) => FocusNode(),
  );

  bool _isLoading = false;

  @override
  void dispose() {
    for (var controller in _controllers) {
      controller.dispose();
    }
    for (var focusNode in _focusNodes) {
      focusNode.dispose();
    }
    super.dispose();
  }

  Future<void> _verifyMyOtp(String phoneNumber) async {
    // Navigator.pushNamedAndRemoveUntil(context, '/home', (route) => false);
    setState(() => _isLoading = true);

    String otp = _controllers.map((c) => c.text).join();

    if (otp.length < otpLength) {
      setState(() => _isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please enter the full OTP")),
      );
      return;
    }

    // Simulate backend call
    await Future.delayed(const Duration(seconds: 1));

    setState(() => _isLoading = false);
    Navigator.pushNamed(
      context,
      '/signup',
      arguments: {'phoneNumber': phoneNumber},
    );
    // bool isRegistered = await _authService.verifyOtp(phoneNumber, otp) ?? false;
    // if (isRegistered) {
    //   Navigator.pushNamedAndRemoveUntil(context, '/home', (route) => false);
    //   driverController.isRegistered.value = true;
    // } else {
    //   Navigator.pushNamed(
    //     context,
    //     '/signup',
    //     arguments: {'phoneNumber': phoneNumber},
    //   );
    // }
  }

  void _resendOtp(phoneNumber) async {
    _authService.requestOtp(phoneNumber);
  }

  @override
  Widget build(BuildContext context) {
    final args =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
    final phoneNumber = args['phoneNumber'] as String;

    double boxWidth = MediaQuery.of(context).size.width / (otpLength + 2);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Verify OTP'),
        backgroundColor: Theme.of(context).primaryColor,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Enter the $otpLength-digit code sent to your phone',
              style: const TextStyle(fontSize: 14),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),

            // OTP Fields
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: List.generate(otpLength, (index) {
                return SizedBox(
                  width: boxWidth,
                  child: TextField(
                    controller: _controllers[index],
                    focusNode: _focusNodes[index],
                    textAlign: TextAlign.center,
                    keyboardType: TextInputType.number,
                    maxLength: 1,
                    decoration: InputDecoration(
                      contentPadding: EdgeInsets.zero,
                      counterText: '',
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(
                          color: Theme.of(context).primaryColor,
                          width: 2,
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(
                          color: Theme.of(context).primaryColor,
                          width: 2,
                        ),
                      ),
                    ),
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    onChanged: (value) {
                      if (value.isNotEmpty && index < otpLength - 1) {
                        _focusNodes[index + 1].requestFocus();
                      }
                      if (index == otpLength - 1 && value.isNotEmpty) {
                        _verifyMyOtp(phoneNumber);
                      }
                    },
                  ),
                );
              }),
            ),

            const SizedBox(height: 30),

            // Resend OTP
            TextButton(
              onPressed: () {
                _resendOtp(phoneNumber);
              },
              child: const Text('Resend OTP'),
            ),

            if (_isLoading) const CircularProgressIndicator(),
          ],
        ),
      ),
    );
  }
}
