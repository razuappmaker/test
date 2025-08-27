import 'package:flutter/material.dart';

class HeartMonitorPage extends StatefulWidget {
  const HeartMonitorPage({super.key});

  @override
  State<HeartMonitorPage> createState() => _HeartMonitorPageState();
}

class _HeartMonitorPageState extends State<HeartMonitorPage>
    with SingleTickerProviderStateMixin {
  final heartController = TextEditingController();
  String status = "";
  Color statusColor = Colors.teal;
  IconData statusIcon = Icons.favorite;

  late AnimationController _controller;
  late Animation<Offset> _offsetAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 600));
    _offsetAnimation = Tween<Offset>(begin: const Offset(0, 1), end: Offset.zero)
        .animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
  }

  void checkHeartRate() {
    final int? heartRate = int.tryParse(heartController.text);
    if (heartRate == null) {
      _showError("সঠিক মান দিন!");
      return;
    }

    String _status;
    Color _color;
    IconData _icon;

    if (heartRate < 60) {
      _status = "Low Heart Rate";
      _color = Colors.orange;
      _icon = Icons.warning_amber_rounded;
    } else if (heartRate <= 100) {
      _status = "Normal Heart Rate";
      _color = Colors.green;
      _icon = Icons.favorite;
    } else {
      _status = "High Heart Rate";
      _color = Colors.red;
      _icon = Icons.dangerous;
    }

    setState(() {
      status = _status;
      statusColor = _color;
      statusIcon = _icon;
    });

    _controller.forward(from: 0);
  }

  void _showError(String msg) {
    setState(() {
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
          end: Alignment.bottomRight,
        ),
      ),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            _buildCard(
              child: TextField(
                controller: heartController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                    labelText: "Heart Rate (BPM)", border: InputBorder.none),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: checkHeartRate,
              style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 40, vertical: 15),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25))),
              child: const Text("Check", style: TextStyle(fontSize: 18)),
            ),
            const SizedBox(height: 25),
            if (status.isNotEmpty)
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
                        Text(status,
                            style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                                color: statusColor)),
                      ],
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
