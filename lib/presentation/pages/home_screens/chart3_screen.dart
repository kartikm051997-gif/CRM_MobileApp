import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../../../core/constatnts/colors.dart';
import '../../../../core/constatnts/font_types.dart';

class Chart3Screen extends StatelessWidget {
  Chart3Screen({super.key});

  final List<String> zones = [
    "Chennai", "Karnataka", "Central TN", "Kerala", "South TN",
    "West1 TN", "AP & Vellore", "West2 TN"
  ];

  final List<int> targetLeads = [1950, 1201, 1500, 1577, 600, 1400, 1200, 1000];
  final List<int> actualLeads = [1200, 951, 1577, 1500, 392, 1004, 633, 460];

  List<BarChartGroupData> _generateBarGroups() {
    return List.generate(zones.length, (index) {
      return BarChartGroupData(
        x: index,
        barsSpace: 4,
        barRods: [
          BarChartRodData(
            toY: targetLeads[index].toDouble(),
            color: Colors.orange,
            width: 14,
            borderRadius: BorderRadius.circular(6),
          ),
          BarChartRodData(
            toY: actualLeads[index].toDouble(),
            color: Colors.deepOrange,
            width: 14,
            borderRadius: BorderRadius.circular(6),
          ),
        ],
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Chart 1"),
        backgroundColor: AppColor.primaryColor2,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: BarChart(
          BarChartData(
            barGroups: _generateBarGroups(),
            titlesData: FlTitlesData(
              leftTitles: AxisTitles(
                sideTitles: SideTitles(showTitles: true),
              ),
              bottomTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  getTitlesWidget: (value, meta) {
                    return Text(
                      zones[value.toInt()],
                      style: TextStyle(fontSize: 10, fontFamily: MyFonts.poppins),
                    );
                  },
                ),
              ),
              topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
              rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            ),
            borderData: FlBorderData(show: true),
            gridData: FlGridData(show: true),
          ),
        ),
      ),
    );
  }
}
