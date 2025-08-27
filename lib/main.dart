import 'package:flutter/material.dart';
import 'pages/bmi_page.dart';
import 'pages/calories_page.dart';
import 'pages/heart_page.dart';
import 'pages/charts_page.dart';
import 'pages/about_page.dart';
import 'pages/contact_page.dart';
import 'pages/privacy_policy_page.dart';

void main() {
  runApp(const HealthMonitorApp());
}

class HealthMonitorApp extends StatefulWidget {
  const HealthMonitorApp({super.key});

  @override
  State<HealthMonitorApp> createState() => _HealthMonitorAppState();
}

class _HealthMonitorAppState extends State<HealthMonitorApp> {
  // Theme Mode (Light or Dark)
  bool _isDarkMode = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      themeMode: _isDarkMode ? ThemeMode.dark : ThemeMode.light,
      theme: ThemeData(
        primarySwatch: Colors.teal,
        brightness: Brightness.light,
      ),
      darkTheme: ThemeData(
        primarySwatch: Colors.teal,
        brightness: Brightness.dark,
      ),
      home: HomeNavigation(
        isDarkMode: _isDarkMode,
        onThemeChanged: (val) {
          setState(() {
            _isDarkMode = val;
          });
        },
      ),
    );
  }
}

class HomeNavigation extends StatefulWidget {
  final bool isDarkMode;
  final Function(bool) onThemeChanged;

  const HomeNavigation({super.key, required this.isDarkMode, required this.onThemeChanged});

  @override
  State<HomeNavigation> createState() => _HomeNavigationState();
}

class _HomeNavigationState extends State<HomeNavigation> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    BMICalculatorPage(),
    CaloriesCalculatorPage(),
    HeartMonitorPage(),
    HealthChartPage(),
  ];

  final List<String> _titles = [
    "BMI Calculator",
    "Calories Calculator",
    "Heart Rate Monitor",
    "Health Charts",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_titles[_currentIndex]),
        centerTitle: true,
        backgroundColor: Colors.teal,
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.teal, Colors.tealAccent],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Center(
                child: Text(
                  "Health App Menu",
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold),
                ),
              ),
            ),
            _buildDrawerItem(Icons.home, "Home", 0),
            _buildDrawerItem(Icons.monitor_weight, "BMI Calculator", 0),
            _buildDrawerItem(Icons.local_fire_department, "Calories", 1),
            _buildDrawerItem(Icons.favorite, "Heart Rate", 2),
            _buildDrawerItem(Icons.show_chart, "Charts", 3),
            const Divider(),
            SwitchListTile(
              title: const Text("Dark Mode"),
              secondary: const Icon(Icons.brightness_6, color: Colors.teal),
              value: widget.isDarkMode,
              onChanged: (val) {
                widget.onThemeChanged(val);
              },
            ),
            const Divider(),
            _buildDrawerItem(Icons.info, "About", null, isPage: true),
            _buildDrawerItem(Icons.contact_mail, "Contact", null, isPage: true),
            _buildDrawerItem(Icons.privacy_tip, "Privacy Policy", null, isPage: true),
          ],
        ),
      ),

      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        selectedItemColor: Colors.teal,
        unselectedItemColor: Colors.grey,
        showUnselectedLabels: true,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
              icon: Icon(Icons.monitor_weight), label: "BMI"),
          BottomNavigationBarItem(
              icon: Icon(Icons.local_fire_department), label: "Calories"),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: "Heart"),
          BottomNavigationBarItem(icon: Icon(Icons.show_chart), label: "Charts"),
        ],
      ),
    );
  }

  Widget _buildDrawerItem(IconData icon, String title, int? pageIndex,
      {bool isPage = false}) {
    return ListTile(
      leading: Icon(icon, color: Colors.teal),
      title: Text(title),
      onTap: () {
        Navigator.pop(context); // close drawer
        if (isPage) {
          if (title == "About") {
            Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => const AboutPage()));
          } else if (title == "Contact") {
            Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => const ContactPage()));
          } else if (title == "Privacy Policy") {
            Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => const PrivacyPolicyPage()));
          }
        } else {
          setState(() {
            _currentIndex = pageIndex!;
          });
        }
      },
    );
  }

}
