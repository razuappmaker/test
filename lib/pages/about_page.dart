import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  Future<void> _launchUrl(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw Exception('Could not launch $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text("About Me"),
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
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Profile Image
              const CircleAvatar(
                radius: 60,
                backgroundImage: AssetImage("assets/images/developer.jpg"),
              ),
              const SizedBox(height: 15),
              const Text(
                "Mohammad Razu Hossen",
                style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white),
              ),
              const SizedBox(height: 5),
              const Text(
                "Flutter & Android Developer",
                style: TextStyle(fontSize: 16, color: Colors.white70),
              ),
              const SizedBox(height: 25),

              // About Card
              Card(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20)),
                elevation: 8,
                margin: const EdgeInsets.symmetric(horizontal: 10),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: const Text(
                    "I i  am a passionate Flutter & Android developer with experience "
                        "in building modern, user-friendly mobile apps. "
                        "My goal is to create impactful apps that solve real-life problems "
                        "and provide a seamless user experience.",
                    style: TextStyle(fontSize: 16, height: 1.5),
                  ),
                ),
              ),

              const SizedBox(height: 25),

              // Skills Card
              Card(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20)),
                elevation: 8,
                margin: const EdgeInsets.symmetric(horizontal: 10),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        "Skills & Expertise",
                        style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.teal),
                      ),
                      SizedBox(height: 12),
                      ListTile(
                        leading: Icon(Icons.phone_android, color: Colors.teal),
                        title: Text("Flutter & Dart"),
                      ),
                      ListTile(
                        leading: Icon(Icons.android, color: Colors.teal),
                        title: Text("Android (Java & Kotlin)"),
                      ),
                      ListTile(
                        leading: Icon(Icons.storage, color: Colors.teal),
                        title: Text("Firebase & SQLite"),
                      ),
                      ListTile(
                        leading: Icon(Icons.design_services, color: Colors.teal),
                        title: Text("UI/UX & Responsive Design"),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 25),

              // Apps Portfolio Section
              const Text(
                "My Apps Portfolio",
                style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white),
              ),
              const SizedBox(height: 15),
              _buildAppCard(
                  "BMI & Health Tracker",
                  "assets/images/bmi_app_logo.png",
                  "https://play.google.com/store/apps/details?id=com.example.bmi"),
              const SizedBox(height: 10),
              _buildAppCard(
                  "Islamic Quiz App",
                  "assets/images/islamic_quiz_logo.png",
                  "https://play.google.com/store/apps/details?id=com.example.quiz"),
              const SizedBox(height: 10),
              _buildAppCard(
                  "Zakat Calculator",
                  "assets/images/zakat_logo.png",
                  "https://play.google.com/store/apps/details?id=com.example.zakat"),

              const SizedBox(height: 25),

              // Footer
              const Text(
                "© 2025 Mohammad Razu Hossen",
                style: TextStyle(color: Colors.white70, fontSize: 14),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAppCard(String appName, String logoPath, String url) {
    return GestureDetector(
      onTap: () => _launchUrl(url),
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        elevation: 6,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
          child: Row(
            children: [
              CircleAvatar(
                radius: 28,
                backgroundImage: AssetImage(logoPath),
                backgroundColor: Colors.transparent,
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Text(
                  appName,
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
              const Icon(Icons.arrow_forward_ios, size: 18, color: Colors.grey),
            ],
          ),
        ),
      ),
    );
  }
}
