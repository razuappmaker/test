import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class HealthChartPage extends StatelessWidget {
  const HealthChartPage({super.key});

  final List<_BMIData> bmiData = const [
    _BMIData("Jan", 22.0),
    _BMIData("Feb", 21.5),
    _BMIData("Mar", 22.5),
    _BMIData("Apr", 23.0),
    _BMIData("May", 22.8),
    _BMIData("Jun", 23.2),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("BMI Progress Chart"),
        centerTitle: true,
        backgroundColor: Colors.teal,
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.teal, Colors.tealAccent],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: Card(
            margin: const EdgeInsets.all(20),
            elevation: 10,
            shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: SfCartesianChart(
                primaryXAxis: CategoryAxis(
                  title: AxisTitle(text: "Month"),
                ),
                primaryYAxis: NumericAxis(
                  title: AxisTitle(text: "BMI"),
                  minimum: 18,
                  maximum: 30,
                  interval: 2,
                ),
                title: ChartTitle(text: 'BMI Progress Over Last 6 Months'),
                legend: Legend(isVisible: true),
                tooltipBehavior: TooltipBehavior(enable: true),
                series: <LineSeries<_BMIData, String>>[
                  LineSeries<_BMIData, String>(
                    dataSource: bmiData,
                    xValueMapper: (_BMIData data, int index) => data.month,
                    yValueMapper: (_BMIData data, int index) => data.bmi,
                    name: 'BMI',
                    dataLabelSettings: DataLabelSettings(isVisible: true),
                    enableTooltip: true,
                    color: Colors.teal,
                    markerSettings: MarkerSettings(
                      isVisible: true,
                      color: Colors.orangeAccent,
                      borderColor: Colors.teal,
                      borderWidth: 2,
                      shape: DataMarkerType.circle,
                    ),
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

class _BMIData {
  final String month;
  final double bmi;
  const _BMIData(this.month, this.bmi);
}
