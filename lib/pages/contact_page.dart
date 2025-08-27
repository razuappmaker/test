import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class ContactPage extends StatelessWidget {
  const ContactPage({super.key});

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
        title: const Text("Contact Me"),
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
          padding: const EdgeInsets.only(top: 100, left: 20, right: 20, bottom: 40),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Profile Avatar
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
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 5),
              const Text(
                "Flutter & Android Developer",
                style: TextStyle(fontSize: 16, color: Colors.white70),
              ),
              const SizedBox(height: 25),

              // Contact Info Card
              Card(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20)),
                elevation: 8,
                margin: const EdgeInsets.symmetric(horizontal: 10),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: const [
                      ListTile(
                        leading: Icon(Icons.email, color: Colors.teal),
                        title: Text("Email"),
                        subtitle: Text("razu@example.com"),
                      ),
                      Divider(),
                      ListTile(
                        leading: Icon(Icons.phone, color: Colors.teal),
                        title: Text("Phone"),
                        subtitle: Text("+965-12345678"),
                      ),
                      Divider(),
                      ListTile(
                        leading: Icon(Icons.location_on, color: Colors.teal),
                        title: Text("Location"),
                        subtitle: Text("Kuwait / Bangladesh"),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // Social Media
              const Text(
                "Connect with me",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 15),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildSocialIcon(
                      icon: Icons.facebook,
                      color: Colors.blue,
                      url: "https://facebook.com/your.username"),
                  const SizedBox(width: 15),
                  _buildSocialIcon(
                      icon: Icons.facebook,
                      color: Colors.green,
                      url: "https://wa.me/96512345678"),
                  const SizedBox(width: 15),
                  _buildSocialIcon(
                      icon: Icons.link,
                      color: Colors.teal,
                      url: "https://www.linkedin.com/in/yourprofile"),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSocialIcon(
      {required IconData icon, required Color color, required String url}) {
    return InkWell(
      onTap: () => _launchUrl(url),
      borderRadius: BorderRadius.circular(40),
      child: CircleAvatar(
        radius: 28,
        backgroundColor: Colors.white,
        child: Icon(icon, color: color, size: 30),
      ),
    );
  }
}
