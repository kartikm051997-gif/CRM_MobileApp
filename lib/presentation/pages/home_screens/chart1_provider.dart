import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class Chart2Provider extends ChangeNotifier {
  // ----- Sample data -----
  final List<String> zones = [
    "Chennai",
    "Karnataka",
    "Central TN",
    "Kerala",
    "South TN",
    "West1 TN",
    "AP & Vellore",
    "West2 TN",
  ];

  final List<int> targetLeads = [1950, 1201, 1500, 1577, 600, 1400, 1200, 1000];
  final List<int> actualLeads = [1245, 981, 1635, 1500, 401, 1064, 673, 507];

  final List<String> sources = [
    "Google Ads",
    "Facebook",
    "Instagram",
    "LinkedIn",
    "YouTube",
    "Twitter",
    "Email Campaign",
    "Referral",
    "Organic Search",
    "Website",
    "Events",
    "Others",
  ];

  // Zone List
  final List<String> zoneList = [
    "CHENNAI",
    "KARNATAKA",
    "CENTRAL TN",
    "KERALA",
    "SOUTH TN",
    "WEST 1 TN",
    "AP & VELLORE",
    "WEST 2 TN",
    "INTERNATIONAL",
    "Not Specified",
  ];

  // Location List
  final List<String> locationList = [
    "Vadapalani",
    "Villupuram",
    "Chengalpattu",
    "Sholinganallur",
    "Madipakkam",
    "Urapakkam",
    "OMR",
    "Tambaram",
  ];

  // Selected values
  String? selectedZone;
  String? selectedLocation;
  String? selectedSource;
  DateTimeRange? selectedDateRange;
  final TextEditingController zoneSearchController = TextEditingController();

  // Chart controllers
  ChartSeriesController? targetCtrl;
  ChartSeriesController? actualCtrl;

  bool zeroPhase = false;

  void setSelectedZone(String? value) {
    selectedZone = value;
    notifyListeners();
  }

  void setSelectedSource(String? value) {
    selectedSource = value;
    refreshAnimation();
    notifyListeners();
  }



  // Date picker
  Future<void> pickDateRange(BuildContext context) async {
    final picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime(2022),
      lastDate: DateTime(2030),
      initialDateRange: selectedDateRange,
    );
    if (picked != null) {
      selectedDateRange = picked;
      refreshAnimation();
      notifyListeners();
    }
  }

  // Build chart data rows
  List<ZoneRow> buildRows() {
    return List.generate(zones.length, (i) {
      final t = zeroPhase ? 0.0 : targetLeads[i].toDouble();
      final a = zeroPhase ? 0.0 : actualLeads[i].toDouble();
      final pct =
      targetLeads[i] == 0 ? 0.0 : (actualLeads[i] / targetLeads[i]) * 100.0;
      return ZoneRow(zone: zones[i], target: t, actual: a, pct: pct);
    });
  }

  // Chart animation
  Future<void> refreshAnimation() async {
    zeroPhase = true;
    notifyListeners();
    await Future.delayed(const Duration(milliseconds: 30));
    targetCtrl?.animate();
    actualCtrl?.animate();

    await Future.delayed(const Duration(milliseconds: 300));
    zeroPhase = false;
    notifyListeners();
    await Future.delayed(const Duration(milliseconds: 16));
    targetCtrl?.animate();
    actualCtrl?.animate();
  }
}

// Model for chart rows
class ZoneRow {
  final String zone;
  final double target;
  final double actual;
  final double pct;

  ZoneRow({
    required this.zone,
    required this.target,
    required this.actual,
    required this.pct,
  });
}
