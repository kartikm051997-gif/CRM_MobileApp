import 'package:crm_draivfmobileapp/core/constatnts/colors.dart';
import 'package:crm_draivfmobileapp/core/constatnts/font_types.dart';
import 'package:crm_draivfmobileapp/core/constatnts/text_dart.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class Chart2Screen extends StatefulWidget {
  const Chart2Screen({super.key});

  @override
  State<Chart2Screen> createState() => _Chart2ScreenState();
}

class _Chart2ScreenState extends State<Chart2Screen> {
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

  // Selected values for dropdowns
  String? selectedZone;
  String? selectedLocation;
  String? selectedSource;
  DateTimeRange? selectedDateRange;
  final TextEditingController _zoneSearchController = TextEditingController();

  // Chart controllers
  ChartSeriesController? _targetCtrl;
  ChartSeriesController? _actualCtrl;

  bool _zeroPhase = false;

  // Build chart data rows
  List<_ZoneRow> _buildRows({required bool zeroPhase}) {
    return List.generate(zones.length, (i) {
      final t = zeroPhase ? 0.0 : targetLeads[i].toDouble();
      final a = zeroPhase ? 0.0 : actualLeads[i].toDouble();
      final pct =
          targetLeads[i] == 0 ? 0.0 : (actualLeads[i] / targetLeads[i]) * 100.0;
      return _ZoneRow(zone: zones[i], target: t, actual: a, pct: pct);
    });
  }

  // Format x-axis labels with percentage
  ChartAxisLabel _xLabelFormatter(AxisLabelRenderDetails args) {
    final zone = args.text;
    final idx = zones.indexOf(zone);
    if (idx >= 0) {
      final pct =
          targetLeads[idx] == 0
              ? 0
              : ((actualLeads[idx] / targetLeads[idx]) * 100).toStringAsFixed(
                1,
              );
      return ChartAxisLabel(
        '$zone ($pct%)',
        const TextStyle(fontSize: 10, fontWeight: FontWeight.w600),
      );
    }
    return ChartAxisLabel(args.text, const TextStyle(fontSize: 10));
  }

  // Chart animation
  Future<void> _refreshAnimation() async {
    if (!mounted) return;
    setState(() => _zeroPhase = true);
    await Future.delayed(const Duration(milliseconds: 30));
    _targetCtrl?.animate();
    _actualCtrl?.animate();

    await Future.delayed(const Duration(milliseconds: 300));
    if (!mounted) return;
    setState(() => _zeroPhase = false);
    await Future.delayed(const Duration(milliseconds: 16));
    _targetCtrl?.animate();
    _actualCtrl?.animate();
  }

  Future<void> _pickDateRange() async {
    final picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime(2022),
      lastDate: DateTime(2030),
      initialDateRange: selectedDateRange,
    );
    if (picked != null) {
      setState(() => selectedDateRange = picked);
      await _refreshAnimation();
    }
  }

  @override
  Widget build(BuildContext context) {
    final rows = _buildRows(zeroPhase: _zeroPhase);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          AppText.chart,
          style: TextStyle(fontFamily: MyFonts.poppins),
        ),
        backgroundColor: AppColor.primaryColor2,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
        child: Column(
          children: [
            const Text(
              AppText.chart2Content,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 15,
                fontFamily: MyFonts.poppins,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              AppText.achievementCount0,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                fontFamily: MyFonts.poppins,
              ),
            ),
            const SizedBox(height: 16),

            Column(
              children: [
                Row(
                  children: [
                    // Calendar Picker
                    Flexible(
                      flex: 1,
                      child: GestureDetector(
                        onTap: _pickDateRange,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 14,
                          ),
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey.shade400),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                Icons.calendar_today,
                                size: 18,
                                color: AppColor.primaryColor2,
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  selectedDateRange == null
                                      ? "Select Date"
                                      : "${selectedDateRange!.start.toString().substring(0, 10)} → ${selectedDateRange!.end.toString().substring(0, 10)}",
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontFamily: MyFonts.poppins,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),

                    // Source Dropdown
                    Flexible(
                      flex: 1,
                      child: DropdownSearch<String>(
                        items: sources, // <-- Use your local list directly
                        selectedItem:
                            selectedSource, // <-- Use your state variable
                        popupProps: PopupProps.menu(
                          showSearchBox: true,
                          searchFieldProps: TextFieldProps(
                            decoration: InputDecoration(
                              hintText: "Search Source",
                              hintStyle: const TextStyle(
                                fontSize: 14,
                                color: Colors.grey,
                                fontFamily: MyFonts.poppins,
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 10,
                              ),
                            ),
                          ),
                          fit: FlexFit.loose,
                          constraints: const BoxConstraints(maxHeight: 300),

                          // ✅ Custom font for dropdown list items
                          itemBuilder: (context, item, isSelected) {
                            return Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 8,
                              ),
                              child: Text(
                                item,
                                style: TextStyle(
                                  fontFamily: MyFonts.poppins,
                                  fontSize: 14,
                                  color:
                                      isSelected
                                          ? Colors.deepOrange
                                          : Colors.black,
                                  fontWeight:
                                      isSelected
                                          ? FontWeight.bold
                                          : FontWeight.w400,
                                ),
                              ),
                            );
                          },
                        ),
                        dropdownDecoratorProps: DropDownDecoratorProps(
                          dropdownSearchDecoration: InputDecoration(
                            labelText: "Select Source",
                            labelStyle: const TextStyle(
                              fontFamily: MyFonts.poppins,
                              fontSize: 14,
                              color: Colors.grey,
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 12,
                            ),
                          ),
                        ),

                        // ✅ Custom selected item style
                        dropdownBuilder: (context, selectedItem) {
                          return Text(
                            selectedItem ?? "Select Source",
                            style: const TextStyle(
                              fontFamily: MyFonts.poppins,
                              fontSize: 14,
                              color: Colors.black,
                              fontWeight: FontWeight.w500,
                            ),
                            overflow: TextOverflow.ellipsis,
                          );
                        },

                        onChanged: (value) {
                          setState(() {
                            selectedSource = value; // <-- Update selected item
                          });
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                // Zone Dropdown
                DropdownButtonFormField2<String>(
                  value: selectedZone,
                  isExpanded: true,
                  decoration: InputDecoration(
                    labelText: "Select Zone",
                    labelStyle: const TextStyle(
                      fontFamily: MyFonts.poppins,
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: const BorderSide(
                        color: Colors.grey,
                        width: 1,
                      ),
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 14,
                    ),
                  ),

                  // ✅ Use "icon" instead of "hint" to fix double arrow issue
                  // hint: const Icon(Icons.arrow_drop_down, color: Colors.black),

                  // ✅ Enable search functionality
                  dropdownSearchData: DropdownSearchData(
                    searchController: _zoneSearchController,
                    searchInnerWidgetHeight: 50,
                    searchInnerWidget: Padding(
                      padding: const EdgeInsets.all(8),
                      child: TextField(
                        controller:
                            _zoneSearchController, // ✅ Use same controller
                        decoration: InputDecoration(
                          isDense: true,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 8,
                          ),
                          hintText: 'Search zone...',
                          hintStyle: const TextStyle(fontSize: 14),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ),
                    ),
                    searchMatchFn: (item, searchValue) {
                      return item.value!.toLowerCase().contains(
                        searchValue.toLowerCase(),
                      );
                    },
                  ),

                  // ✅ Clear search when dropdown closes
                  onMenuStateChange: (isOpen) {
                    if (!isOpen) {
                      _zoneSearchController.clear();
                    }
                  },

                  // ✅ Populate dropdown items
                  items:
                      zoneList.map((String zone) {
                        return DropdownMenuItem<String>(
                          value: zone,
                          child: Text(
                            zone,
                            style: const TextStyle(
                              fontFamily: MyFonts.poppins,
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        );
                      }).toList(),

                  // ✅ Update selected value
                  onChanged: (value) {
                    setState(() {
                      selectedZone = value;
                    });
                  },
                ),
                const SizedBox(height: 20),
              ],
            ),

            const SizedBox(height: 14),

            // Chart
            Expanded(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: SizedBox(
                  width: 640,
                  child: SfCartesianChart(
                    legend: Legend(
                      isVisible: true,
                      textStyle: const TextStyle(
                        fontFamily: MyFonts.poppins,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Colors.black,
                      ),
                    ),
                    tooltipBehavior: TooltipBehavior(
                      enable: true,
                      textStyle: const TextStyle(
                        fontFamily: MyFonts.poppins,
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                      ),
                    ),
                    primaryXAxis: CategoryAxis(
                      labelRotation: 315,
                      labelIntersectAction: AxisLabelIntersectAction.rotate45,
                      axisLabelFormatter: _xLabelFormatter,
                      majorGridLines: const MajorGridLines(width: 0),
                      axisLine: const AxisLine(width: 0.6),
                      labelStyle: const TextStyle(
                        fontFamily: MyFonts.poppins,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    primaryYAxis: NumericAxis(
                      title: AxisTitle(
                        text: 'Number of Leads',
                        textStyle: const TextStyle(
                          fontFamily: MyFonts.poppins,
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                      majorGridLines: const MajorGridLines(width: 0.5),
                      axisLine: const AxisLine(width: 0),
                      labelStyle: const TextStyle(
                        fontFamily: MyFonts.poppins,
                        fontSize: 10,
                      ),
                    ),
                    series: <CartesianSeries<_ZoneRow, String>>[
                      ColumnSeries<_ZoneRow, String>(
                        name: 'Target Leads',
                        dataSource: rows,
                        xValueMapper: (r, _) => r.zone,
                        yValueMapper: (r, _) => r.target,
                        width: 0.6,
                        spacing: 0.1,
                        color: Colors.orange,
                        borderRadius: BorderRadius.circular(4),
                        onRendererCreated: (ctrl) => _targetCtrl = ctrl,
                        animationDuration: 800,
                        dataLabelSettings: const DataLabelSettings(
                          isVisible: true,
                          labelAlignment: ChartDataLabelAlignment.outer,
                          textStyle: TextStyle(
                            fontFamily: MyFonts.poppins,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                      ),
                      ColumnSeries<_ZoneRow, String>(
                        name: 'Actual Leads',
                        dataSource: rows,
                        xValueMapper: (r, _) => r.zone,
                        yValueMapper: (r, _) => r.actual,
                        width: 0.6,
                        spacing: 0.1,
                        color: Colors.deepOrange,
                        borderRadius: BorderRadius.circular(4),
                        onRendererCreated: (ctrl) => _actualCtrl = ctrl,
                        animationDuration: 800,
                        dataLabelSettings: const DataLabelSettings(
                          isVisible: true,
                          labelAlignment: ChartDataLabelAlignment.outer,
                          textStyle: TextStyle(
                            fontFamily: MyFonts.poppins,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                      ),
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

// Model for chart rows
class _ZoneRow {
  final String zone;
  final double target;
  final double actual;
  final double pct;

  _ZoneRow({
    required this.zone,
    required this.target,
    required this.actual,
    required this.pct,
  });
}
