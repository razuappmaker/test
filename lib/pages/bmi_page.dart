import 'package:flutter/material.dart';

class BMICalculatorPage extends StatefulWidget {
  const BMICalculatorPage({super.key});

  @override
  State<BMICalculatorPage> createState() => _BMICalculatorPageState();
}

class _BMICalculatorPageState extends State<BMICalculatorPage> {
  final TextEditingController _feetController = TextEditingController();
  final TextEditingController _inchController = TextEditingController();
  final TextEditingController _weightController = TextEditingController();
  final TextEditingController _ageController = TextEditingController();

  double? _bmi;
  String _resultText = "";
  String _recommendation = "";
  Color _resultColor = Colors.teal.shade50;

  void _calculateBMI() {
    final int? feet = int.tryParse(_feetController.text);
    final int? inch = int.tryParse(_inchController.text);
    final double? weight = double.tryParse(_weightController.text);
    final int? age = int.tryParse(_ageController.text);

    if (feet != null &&
        inch != null &&
        weight != null &&
        age != null &&
        feet > 0 &&
        weight > 0 &&
        age > 0) {
      // ✅ Convert feet + inch → meter
      final totalInches = (feet * 12) + inch;
      final heightInMeters = totalInches * 0.0254;

      final double bmi = weight / (heightInMeters * heightInMeters);

      setState(() {
        _bmi = bmi;

        if (bmi < 18.5) {
          _resultText = "Underweight";
          _resultColor = Colors.lightBlue.shade100;
        } else if (bmi < 24.9) {
          _resultText = "Normal";
          _resultColor = Colors.green.shade200;
        } else if (bmi < 29.9) {
          _resultText = "Overweight";
          _resultColor = Colors.orange.shade200;
        } else {
          _resultText = "Obese";
          _resultColor = Colors.red.shade300;
        }

        // ✅ Age-specific Recommendations
        if (age < 18) {
          _recommendation =
          "For children & teens, BMI is age- and gender-specific.\nConsult a pediatrician for accurate evaluation.";
        } else if (age >= 18 && age <= 64) {
          _recommendation =
          "For adults, maintaining a BMI between 18.5–24.9 is considered healthy.";
        } else {
          _recommendation =
          "For seniors (65+), a slightly higher BMI may be normal.\nConsult a doctor for personalized advice.";
        }
      });
    } else {
      setState(() {
        _resultText = "⚠️ Please enter valid values!";
        _recommendation = "";
        _resultColor = Colors.grey.shade200;
      });
    }
  }

  Widget _buildBMITable() {
    return Card(
      margin: const EdgeInsets.only(top: 20),
      elevation: 5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: const BoxDecoration(
              color: Colors.teal,
              borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
            ),
            child: const Text(
              "BMI Categories",
              style: TextStyle(
                  color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
          ),
          Table(
            border: TableBorder.all(color: Colors.grey.shade300, width: 1),
            children: const [
              TableRow(
                decoration: BoxDecoration(color: Color(0xFFE0F7FA)),
                children: [
                  Padding(
                    padding: EdgeInsets.all(8),
                    child: Text("BMI Range",
                        style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
                  Padding(
                    padding: EdgeInsets.all(8),
                    child: Text("Category",
                        style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
              TableRow(children: [
                Padding(
                  padding: EdgeInsets.all(8),
                  child: Text("< 18.5"),
                ),
                Padding(
                  padding: EdgeInsets.all(8),
                  child: Text("Underweight"),
                ),
              ]),
              TableRow(children: [
                Padding(
                  padding: EdgeInsets.all(8),
                  child: Text("18.5 – 24.9"),
                ),
                Padding(
                  padding: EdgeInsets.all(8),
                  child: Text("Normal"),
                ),
              ]),
              TableRow(children: [
                Padding(
                  padding: EdgeInsets.all(8),
                  child: Text("25 – 29.9"),
                ),
                Padding(
                  padding: EdgeInsets.all(8),
                  child: Text("Overweight"),
                ),
              ]),
              TableRow(children: [
                Padding(
                  padding: EdgeInsets.all(8),
                  child: Text("30+"),
                ),
                Padding(
                  padding: EdgeInsets.all(8),
                  child: Text("Obese"),
                ),
              ]),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Age
          TextField(
            controller: _ageController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: "Age (years)",
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.cake, color: Colors.teal),
            ),
          ),
          const SizedBox(height: 12),

          // Height (Feet & Inch)
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _feetController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: "Height (ft)",
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.height, color: Colors.teal),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: TextField(
                  controller: _inchController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: "Height (inch)",
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),

          // Weight
          TextField(
            controller: _weightController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: "Weight (kg)",
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.monitor_weight, color: Colors.teal),
            ),
          ),

          const SizedBox(height: 20),

          // Calculate Button
          ElevatedButton(
            onPressed: _calculateBMI,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.teal,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text(
              "Calculate BMI",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: 20),

          // Result Card
          if (_bmi != null)
            Card(
              color: _resultColor,
              elevation: 6,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "BMI: ${_bmi!.toStringAsFixed(2)}",
                      style: const TextStyle(
                          fontSize: 22, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      "Result: $_resultText",
                      style: const TextStyle(
                          fontSize: 20, fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      _recommendation,
                      style: const TextStyle(
                          fontSize: 16, color: Colors.black87),
                    ),
                  ],
                ),
              ),
            ),

          // ✅ BMI Table
          _buildBMITable(),
        ],
      ),
    );
  }
}
