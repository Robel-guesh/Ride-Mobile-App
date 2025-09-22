import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HelpSupportScreen extends StatelessWidget {
  const HelpSupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Help & Support"),
        backgroundColor: Colors.blue[600],
      ),
      body: ListView(
        children: [
          Center(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Card(
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.headset_mic_rounded,
                        color: Colors.blue[600],
                        size: 60,
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        "Need Help?",
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        "We’re here to support you. Reach out to us through any of the options below:",
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 16, color: Colors.black87),
                      ),
                      const SizedBox(height: 24),

                      // Contact options
                      Column(
                        children: [
                          ListTile(
                            leading: const Icon(
                              Icons.email,
                              color: Colors.blue,
                            ),
                            title: const Text("Email Us"),
                            subtitle: const Text("support@nyatride.com"),
                            onTap: () {
                              // Implement email launcher
                            },
                          ),
                          Divider(color: Colors.grey.shade300),
                          ListTile(
                            leading: const Icon(
                              Icons.phone,
                              color: Colors.green,
                            ),
                            title: const Text("Call Us"),
                            subtitle: const Text("7787"),
                            onTap: () {
                              // Implement phone dialer
                            },
                          ),
                          Divider(color: Colors.grey.shade300),
                          ListTile(
                            leading: const Icon(
                              Icons.chat_bubble,
                              color: Colors.purple,
                            ),
                            title: const Text("Live Chat"),
                            subtitle: const Text("Chat with our support team"),
                            onTap: () {
                              // Navigate to chat screen
                            },
                          ),
                        ],
                      ),

                      const SizedBox(height: 24),

                      // FAQ Section
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          "Frequently Asked Questions",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.grey[800],
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      // ExpansionTile(
                      //   title: const Text("How do I reset my password?"),
                      //   children: const [
                      //     Padding(
                      //       padding: EdgeInsets.all(8.0),
                      //       child: Text(
                      //         "Go to Settings > Account > Reset Password and follow the steps.",
                      //         style: TextStyle(color: Colors.black87),
                      //       ),
                      //     ),
                      //   ],
                      // ),
                      ExpansionTile(
                        title: const Text("How can I delete my account?"),
                        children: const [
                          Padding(
                            padding: EdgeInsets.all(8.0),
                            child: Text(
                              "Go to Settings > Delete Account and follow the instructions.",
                              style: TextStyle(color: Colors.black87),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
