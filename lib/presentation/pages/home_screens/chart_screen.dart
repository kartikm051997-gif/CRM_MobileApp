import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../../core/constatnts/font_types.dart';
import '../../../core/constatnts/colors.dart';

class ChartDetailsScreen extends StatelessWidget {
  final int chartIndex;
  final List<String> zones;
  final List<int> targetLeads;
  final List<int> actualLeads;

  const ChartDetailsScreen({
    super.key,
    required this.chartIndex,
    required this.zones,
    required this.targetLeads,
    required this.actualLeads,
  });

  List<BarChartGroupData> _generateVerticalBars() {
    return List.generate(zones.length, (index) {
      return BarChartGroupData(
        x: index,
        barRods: [
          BarChartRodData(
            toY: targetLeads[index].toDouble(),
            color: Colors.orange,
            width: 8,
            borderRadius: BorderRadius.circular(2),
          ),
          BarChartRodData(
            toY: actualLeads[index].toDouble(),
            color: Colors.deepOrange,
            width: 8,
            borderRadius: BorderRadius.circular(2),
          ),
        ],
      );
    });
  }

  List<BarChartGroupData> _generateHorizontalBars() {
    return List.generate(zones.length, (index) {
      return BarChartGroupData(
        x: index,
        barRods: [
          BarChartRodData(
            toY: targetLeads[index].toDouble(),
            color: Colors.orange,
            width: 8,
            borderRadius: BorderRadius.circular(2),
          ),
        ],
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final bool isHorizontal = chartIndex >= 4;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Chart ${chartIndex + 1}",
          style: TextStyle(color: Colors.white, fontFamily: MyFonts.poppins),
        ),
        centerTitle: true,
        backgroundColor: AppColor.primaryColor2,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Column(
        children: [
          Text("mbmnb"),
          Text("mbmnb"),
          Text("mbmnb"),
          Text("mbmnb"),
          Text("mbmnb"),
          Text("mbmnb"),
          Text("mbmnb"),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(15),
              child: BarChart(
                BarChartData(
                  alignment: BarChartAlignment.spaceEvenly,
                  maxY: 2200,
                  gridData: FlGridData(show: true),
                  borderData: FlBorderData(show: false),
                  titlesData: FlTitlesData(
                    topTitles: AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    rightTitles: AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 50,
                        getTitlesWidget: (value, meta) {
                          if (value.toInt() < zones.length) {
                            return Transform.rotate(
                              alignment: Alignment.bottomCenter,
                              angle: -1,
                              child: Text(
                                zones[value.toInt()],
                                style: const TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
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
                        reservedSize: 30,
                        getTitlesWidget: (value, meta) {
                          return Text(
                            value.toInt().toString(),
                            style: const TextStyle(fontSize: 10),
                          );
                        },
                      ),
                    ),
                  ),
                  barGroups:
                      isHorizontal
                          ? _generateHorizontalBars()
                          : _generateVerticalBars(),
                ),
              ),
            ),
          ),
          SizedBox(height: 70,),
        ],
      ),
    );
  }
}
