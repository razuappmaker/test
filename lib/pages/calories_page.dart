import 'package:flutter/material.dart';

class CaloriesCalculatorPage extends StatefulWidget {
  const CaloriesCalculatorPage({super.key});

  @override
  State<CaloriesCalculatorPage> createState() => _CaloriesCalculatorPageState();
}

class _CaloriesCalculatorPageState extends State<CaloriesCalculatorPage>
    with SingleTickerProviderStateMixin {
  final ageController = TextEditingController();
  final heightController = TextEditingController();
  final weightController = TextEditingController();
  String gender = "Male";

  double? calories;
  String status = "";
  Color statusColor = Colors.teal;
  IconData statusIcon = Icons.check_circle;

  late AnimationController _controller;
  late Animation<Offset> _offsetAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _offsetAnimation = Tween<Offset>(begin: const Offset(0, 1), end: Offset.zero)
        .animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
  }

  void calculateCalories() {
    final int? age = int.tryParse(ageController.text);
    final double? height = double.tryParse(heightController.text);
    final double? weight = double.tryParse(weightController.text);

    if (age == null || height == null || weight == null) {
      _showError("সঠিক মান দিন!");
      return;
    }

    // BMR Calculation (Mifflin-St Jeor)
    double bmr;
    if (gender == "Male") {
      bmr = 10 * weight + 6.25 * height - 5 * age + 5;
    } else {
      bmr = 10 * weight + 6.25 * height - 5 * age - 161;
    }

    String _status = "Normal";
    Color _color = Colors.green;
    IconData _icon = Icons.check_circle;

    if (bmr < 1200) {
      _status = "Low Calories";
      _color = Colors.orange;
      _icon = Icons.warning_amber_rounded;
    } else if (bmr > 3000) {
      _status = "High Calories";
      _color = Colors.red;
      _icon = Icons.dangerous;
    }

    setState(() {
      calories = bmr;
      status = _status;
      statusColor = _color;
      statusIcon = _icon;
    });

    _controller.forward(from: 0);
  }

  void _showError(String msg) {
    setState(() {
      calories = null;
      status = msg;
      statusColor = Colors.red;
      statusIcon = Icons.error;
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget _buildCard({required Widget child}) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      elevation: 8,
      child: Padding(padding: const EdgeInsets.all(15), child: child),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
            colors: [Colors.teal, Colors.tealAccent],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight),
      ),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            _buildCard(
              child: DropdownButton<String>(
                value: gender,
                items: const [
                  DropdownMenuItem(value: "Male", child: Text("পুরুষ")),
                  DropdownMenuItem(value: "Female", child: Text("মহিলা")),
                ],
                onChanged: (val) {
                  setState(() {
                    gender = val!;
                  });
                },
              ),
            ),
            const SizedBox(height: 15),
            _buildCard(
              child: TextField(
                controller: ageController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                    labelText: "বয়স", border: InputBorder.none),
              ),
            ),
            const SizedBox(height: 15),
            _buildCard(
              child: TextField(
                controller: heightController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                    labelText: "উচ্চতা (সেমি)", border: InputBorder.none),
              ),
            ),
            const SizedBox(height: 15),
            _buildCard(
              child: TextField(
                controller: weightController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                    labelText: "ওজন (কেজি)", border: InputBorder.none),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: calculateCalories,
              style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 40, vertical: 15),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25))),
              child:
              const Text("Calculate", style: TextStyle(fontSize: 18)),
            ),
            const SizedBox(height: 25),
            if (calories != null)
              SlideTransition(
                position: _offsetAnimation,
                child: Card(
                  elevation: 12,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20)),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        Icon(statusIcon, size: 60, color: statusColor),
                        const SizedBox(height: 10),
                        Text("Daily Calories: ${calories!.toStringAsFixed(0)} kcal",
                            style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                                color: statusColor)),
                        const SizedBox(height: 10),
                        Text("Status: $status",
                            style:
                            TextStyle(fontSize: 18, color: statusColor)),
                      ],
                    ),
                  ),
                ),
              )
          ],
        ),
      ),
    );
  }
}
