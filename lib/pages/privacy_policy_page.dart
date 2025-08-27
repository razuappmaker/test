import 'package:flutter/material.dart';

class PrivacyPolicyPage extends StatelessWidget {
  const PrivacyPolicyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text("Privacy Policy"),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.teal, Colors.tealAccent],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SingleChildScrollView(
          padding:
          const EdgeInsets.only(top: 100, left: 20, right: 20, bottom: 40),
          child: Card(
            shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            elevation: 8,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    "Privacy Policy",
                    style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.teal),
                  ),
                  SizedBox(height: 15),
                  Text(
                    "This Privacy Policy explains how we collect, use, and protect your personal data "
                        "when you use our Health Monitoring App. By using this app, you agree to the terms "
                        "described below:\n\n"
                        "1. Data Collection: We may collect personal information like age, weight, height, "
                        "and health metrics you enter for app functionality.\n\n"
                        "2. Data Usage: Your data is used solely to provide personalized health calculations "
                        "and insights within the app.\n\n"
                        "3. Data Protection: We do not share your personal data with third parties. All data is "
                        "stored securely on your device.\n\n"
                        "4. Updates: We may update this privacy policy periodically. Users will be notified within "
                        "the app if significant changes are made.\n\n"
                        "Thank you for trusting our Health Monitoring App. Your privacy is our priority.",
                    style: TextStyle(fontSize: 16, height: 1.5),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
