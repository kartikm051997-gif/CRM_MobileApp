import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../../../core/constatnts/colors.dart';
import '../../../../core/constatnts/font_types.dart';

class Chart8Screen extends StatelessWidget {
  Chart8Screen({super.key});

  final List<String> zones = [
    "Chennai", "Karnataka", "Central TN", "Kerala", "South TN",
    "West1 TN", "AP & Vellore", "West2 TN"
  ];

  final List<int> targetLeads = [1950, 1201, 1500, 1577, 600, 1400, 1200, 1000];
  final List<int> actualLeads = [1200, 951, 1577, 1500, 392, 1004, 633, 460];

  /// Generate Vertical Bars
  List<BarChartGroupData> _generateVerticalBars() {
    return List.generate(zones.length, (index) {
      return BarChartGroupData(
        x: index,
        barRods: [
          BarChartRodData(
            toY: targetLeads[index].toDouble(),
            color: Colors.orange,
            width: 6, // 🔹 Reduced bar width
            borderRadius: BorderRadius.circular(4),
          ),
          BarChartRodData(
            toY: actualLeads[index].toDouble(),
            color: Colors.deepOrange,
            width: 6, // 🔹 Reduced bar width
            borderRadius: BorderRadius.circular(4),
          ),
        ],
        barsSpace: 3, // 🔹 Reduced space between grouped bars
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Chart 8"),
        backgroundColor: AppColor.primaryColor2,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0), // 🔹 Reduced overall padding
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: SizedBox(
            width: 500, // 🔹 Reduced chart width for better compact view
            child: BarChart(
              BarChartData(
                alignment: BarChartAlignment.spaceBetween, // 🔹 Less spacing than spaceAround
                barGroups: _generateVerticalBars(),
                gridData: FlGridData(show: true),
                borderData: FlBorderData(show: false),
                titlesData: FlTitlesData(
                  topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 40, // 🔹 Reduced bottom space
                      getTitlesWidget: (value, meta) {
                        if (value.toInt() < zones.length) {
                          return Transform.rotate(
                            angle: -0.3, // 🔹 Slight tilt for compact labels
                            child: Text(
                              zones[value.toInt()],
                              style: const TextStyle(
                                fontSize: 9,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          );
                        }
                        return const SizedBox();
                      },
                    ),
                  ),
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 28, // 🔹 Reduced left padding
                      getTitlesWidget: (value, meta) {
                        return Text(
                          value.toInt().toString(),
                          style: const TextStyle(fontSize: 9),
                        );
                      },
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
