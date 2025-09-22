// pages/phone_input_page.dart
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class PhoneInputPage extends StatefulWidget {
  final VoidCallback onToggleTheme;
  const PhoneInputPage({super.key, required this.onToggleTheme});
  @override
  State<PhoneInputPage> createState() => _PhoneInputPageState();
}

class _PhoneInputPageState extends State<PhoneInputPage> {
  final TextEditingController _phoneController = TextEditingController();
  bool _loading = false;
  Future<void> _sendPhone() async {
    setState(() => _loading = true);
    final response = await http.post(
      Uri.parse('http://localhost:3000/registerDriver'),
      body: {'phone': _phoneController.text},
    );
    setState(() => _loading = false);
    if (response.statusCode == 200) {
      Navigator.pushNamed(context, '/otp', arguments: _phoneController.text);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Enter Phone'),
        actions: [
          IconButton(
            icon: const Icon(Icons.brightness_6),
            onPressed: widget.onToggleTheme,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _phoneController,
              decoration: const InputDecoration(labelText: 'Phone'),
              keyboardType: TextInputType.phone,
            ),
            const SizedBox(height: 24),
            _loading
                ? const CircularProgressIndicator()
                : ElevatedButton(
                    onPressed: _sendPhone,
                    child: const Text('Send OTP'),
                  ),
          ],
        ),
      ),
    );
  }
}
