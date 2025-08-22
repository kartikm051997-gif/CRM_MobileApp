import 'package:crm_draivfmobileapp/core/constatnts/colors.dart';
import 'package:crm_draivfmobileapp/core/constatnts/font_types.dart';
import 'package:flutter/material.dart';
import '../../../core/constatnts/images.dart';
import 'chart1_screen.dart';
import 'chart2_screen.dart';
import 'chart3_screen.dart';
import 'chart4_screen.dart';
import 'chart5_screen.dart';
import 'chart6_screen.dart';
import 'chart7_screen.dart';
import 'chart8_screen.dart';
import 'chart_screen.dart';
import '../login/login_screen.dart';

class DashboardScreen extends StatefulWidget {
  final String userEmail;

  const DashboardScreen({super.key, required this.userEmail});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final List<Widget> chartPages = [
    Chart1Screen(),
    Chart2Screen(),
    Chart3Screen(),
    Chart4Screen(),
    Chart5Screen(),
    Chart6Screen(),
    Chart7Screen(),
    Chart8Screen(),
  ];


  void _logout(BuildContext context) {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => const LoginScreen()),
          (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: _buildDrawer(context),
      appBar: AppBar(
        iconTheme: IconThemeData(color: AppColor.whiteColor),
        centerTitle: true,
        title: Image.asset(AppImages.logo, height: 30, width: 200),
        backgroundColor: AppColor.primaryColor2,
      ),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: ListView(
          children: [
            Text(
              "Dashboard - Charts",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                fontFamily: MyFonts.poppins,
              ),
            ),
            const SizedBox(height: 10),

            /// ✅ 8 Chart Buttons
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.6,
              ),
              itemCount: chartPages.length,
              itemBuilder: (context, index) {
                return ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColor.primaryColor2,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    padding: const EdgeInsets.all(12),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => chartPages[index]),
                    );
                  },
                  child: Text(
                    "Chart ${index + 1}",
                    style: TextStyle(
                      fontSize: 16,
                      fontFamily: MyFonts.poppins,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                );
              },
            ),          ],
        ),
      ),
    );
  }

  /// ✅ Drawer Widget
  Widget _buildDrawer(BuildContext context) {
    return Drawer(
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppColor.primaryColor1, AppColor.primaryColor2],
          ),
        ),
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            UserAccountsDrawerHeader(
              margin: EdgeInsets.zero,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [AppColor.primaryColor1, AppColor.primaryColor2],
                ),
              ),
              currentAccountPicture: CircleAvatar(
                radius: 35,
                backgroundColor: Colors.transparent,
                child: ClipOval(
                  child: Image.asset(
                    AppImages.profileImage,
                    fit: BoxFit.cover,
                    width: 70,
                    height: 70,
                  ),
                ),
              ),
              accountName: Text(
                "Karthick",
                style: TextStyle(
                  fontSize: 16,
                  fontFamily: MyFonts.poppins,
                  color: Colors.white,
                ),
              ),
              accountEmail: Text(
                widget.userEmail,
                style: TextStyle(
                  fontSize: 14,
                  fontFamily: MyFonts.poppins,
                  color: Colors.white,
                ),
              ),
            ),
            ExpansionTile(
              leading: const Icon(Icons.dashboard, color: Colors.white),
              title: _drawerText("Dashboard"),
              trailing: const Icon(Icons.arrow_drop_down, color: Colors.white),
              children: [
                _buildSubMenuItem(
                  title: "Main Dashboard",
                  onTap: () => Navigator.pop(context),
                ),
                _buildSubMenuItem(
                  title: "Tele Dashboard",
                  onTap: () => Navigator.pop(context),
                ),
              ],
            ),
            ExpansionTile(
              leading: const Icon(Icons.call, color: Colors.white),
              title: _drawerText("Leads"),
              trailing: const Icon(Icons.arrow_drop_down, color: Colors.white),
              children: [
                _buildSubMenuItem(
                  title: "Domestic Leads",
                  onTap: () => Navigator.pop(context),
                ),
                _buildSubMenuItem(
                  title: "International Leads",
                  onTap: () => Navigator.pop(context),
                ),
              ],
            ),
            ExpansionTile(
              leading: const Icon(Icons.leaderboard, color: Colors.white),
              title: _drawerText("Donor Leads"),
              trailing: const Icon(Icons.arrow_drop_down, color: Colors.white),
              children: [
                _buildSubMenuItem(
                  title: "Donor Leads",
                  onTap: () => Navigator.pop(context),
                ),
                _buildSubMenuItem(
                  title: "Donor Leads New",
                  onTap: () => Navigator.pop(context),
                ),
              ],
            ),
            _buildDrawerItem(
              icon: Icons.school,
              title: "Course",
              onTap: () => Navigator.pop(context),
            ),
            _buildDrawerItem(
              icon: Icons.person,
              title: "Enquiry",
              onTap: () => Navigator.pop(context),
            ),
            Divider(color: Colors.white.withOpacity(0.3)),
            _buildDrawerItem(
              icon: Icons.logout,
              title: "Logout",
              onTap: () {
                Navigator.pop(context);
                _logout(context);
              },
              isLogout: true,
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Text _drawerText(String title) {
    return Text(
      title,
      style: TextStyle(
        color: Colors.white,
        fontFamily: MyFonts.poppins,
        fontSize: 16,
      ),
    );
  }

  Widget _buildDrawerItem({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    bool isLogout = false,
  }) {
    return ListTile(
      leading: Icon(
        icon,
        color: isLogout ? Colors.redAccent : Colors.white,
        size: 24,
      ),
      title: Text(
        title,
        style: TextStyle(
          color: isLogout ? Colors.redAccent : Colors.white,
          fontFamily: MyFonts.poppins,
          fontSize: 16,
        ),
      ),
      onTap: onTap,
    );
  }

  Widget _buildSubMenuItem({
    required String title,
    required VoidCallback onTap,
  }) {
    return ListTile(
      contentPadding: const EdgeInsets.only(left: 72, right: 16),
      dense: true,
      title: Text(
        title,
        style: TextStyle(
          color: Colors.white.withOpacity(0.9),
          fontFamily: MyFonts.poppins,
          fontSize: 15,
        ),
      ),
      onTap: onTap,
    );
  }
}
