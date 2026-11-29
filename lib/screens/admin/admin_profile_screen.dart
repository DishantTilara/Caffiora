import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'admin_dashboard_screen.dart';
import 'admin_management_screen.dart';
import 'admin_orders_screen.dart';
import 'admin_reports_screen.dart';
import 'admin_login_screen.dart';

class AdminProfileScreen extends StatefulWidget {
  const AdminProfileScreen({super.key});

  @override
  State<AdminProfileScreen> createState() =>
      _AdminProfileScreenState();
}

class _AdminProfileScreenState
    extends State<AdminProfileScreen> {
  // ============================================================
  // COLORS
  // ============================================================

  static const MaterialColor _background =
      MaterialColor(0xFFF3E9D8, {});

  static const MaterialColor _brown =
      MaterialColor(0xFF3B2418, {});

  static const MaterialColor _textBrown =
      MaterialColor(0xFF6F4E37, {});

  static const MaterialColor _headerBorder =
      MaterialColor(0xFFA58D7A, {});

  static const MaterialColor _badgeBackground =
      MaterialColor(0xFFF3DCCB, {});

  static const MaterialColor _divider =
      MaterialColor(0xCCE4CEBD, {});

  static const MaterialColor _activeNav =
      MaterialColor(0xFFD0AE9B, {});

  @override
  void initState() {
    super.initState();

    SystemChrome.setEnabledSystemUIMode(
      SystemUiMode.immersiveSticky,
    );
  }

  void _message(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          duration: const Duration(
            milliseconds: 900,
          ),
        ),
      );
  }

  void _openDashboard() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) =>
            const AdminDashboardScreen(),
      ),
    );
  }

  void _openManagement() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) =>
            const AdminManagementScreen(),
      ),
    );
  }

  void _openOrders() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) =>
            const AdminOrdersScreen(),
      ),
    );
  }

  void _openReports() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) =>
            const AdminReportsScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: _background,
      body: Center(
        child: AspectRatio(
          aspectRatio: 390 / 844,
          child: LayoutBuilder(
            builder: (context, constraints) {
              final double scale =
                  constraints.maxWidth / 390;

              return Stack(
                children: [
                  // ============================================
                  // HEADER
                  // ============================================
                  Positioned(
                    left: 0,
                    top: 43 * scale,
                    width: 390 * scale,
                    height: 50 * scale,
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(
                          color: _headerBorder,
                          width: 0.7 * scale,
                        ),
                      ),
                    ),
                  ),

                  // CAFFIORA
                  Positioned(
                    left: 10 * scale,
                    top: 46 * scale,
                    width: 220 * scale,
                    height: 43 * scale,
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'CAFFIORA',
                        maxLines: 1,
                        softWrap: false,
                        style: TextStyle(
                          fontFamily:
                              'Cormorant Garamond',
                          fontWeight:
                              FontWeight.w600,
                          fontSize: 34 * scale,
                          height: 41 / 34,
                          letterSpacing:
                              2.72 * scale,
                          color: _brown,
                        ),
                      ),
                    ),
                  ),

                  // Notification
                  Positioned(
                    left: 345 * scale,
                    top: 53 * scale,
                    width: 30 * scale,
                    height: 30 * scale,
                    child: GestureDetector(
                      behavior:
                          HitTestBehavior.opaque,
                      onTap: () {
                        _message(
                          'Admin notifications will be connected later.',
                        );
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: Colors.black,
                            width: 1 * scale,
                          ),
                        ),
                        alignment: Alignment.center,
                        child: Icon(
                          Icons
                              .notifications_none_outlined,
                          size: 22 * scale,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ),

                  // ============================================
                  // PROFILE TITLE
                  // ============================================
                  Positioned(
                    left: 22 * scale,
                    top: 104 * scale,
                    width: 120 * scale,
                    height: 42 * scale,
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Profile',
                        maxLines: 1,
                        softWrap: false,
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontWeight:
                              FontWeight.w600,
                          fontSize: 28 * scale,
                          height: 42 / 28,
                          letterSpacing:
                              2.24 * scale,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ),

                  // ============================================
                  // ADMIN PROFILE CARD
                  // ============================================
                  Positioned(
                    left: 20 * scale,
                    top: 157 * scale,
                    width: 350 * scale,
                    height: 88 * scale,
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius:
                            BorderRadius.circular(
                          8 * scale,
                        ),
                      ),
                    ),
                  ),

                  // Profile icon
                  Positioned(
                    left: 33 * scale,
                    top: 171 * scale,
                    width: 60 * scale,
                    height: 60 * scale,
                    child: Icon(
                      Icons.account_circle,
                      size: 60 * scale,
                      color: Colors.black,
                    ),
                  ),

                  // Om Sidpara
                  Positioned(
                    left: 107 * scale,
                    top: 162 * scale,
                    width: 190 * scale,
                    height: 36 * scale,
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Om Sidpara',
                        maxLines: 1,
                        softWrap: false,
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontWeight:
                              FontWeight.w400,
                          fontSize: 24 * scale,
                          height: 36 / 24,
                          letterSpacing:
                              1.92 * scale,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ),

                  // Administrator badge
                  Positioned(
                    left: 107 * scale,
                    top: 210 * scale,
                    width: 165 * scale,
                    height: 28 * scale,
                    child: Container(
                      decoration: BoxDecoration(
                        color: _badgeBackground,
                        borderRadius:
                            BorderRadius.circular(
                          16 * scale,
                        ),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        'ADMINISTRATOR',
                        maxLines: 1,
                        softWrap: false,
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontWeight:
                              FontWeight.w400,
                          fontSize: 14 * scale,
                          height: 21 / 14,
                          letterSpacing:
                              1.12 * scale,
                          color: _textBrown,
                        ),
                      ),
                    ),
                  ),

                  // ============================================
                  // SETTINGS CARD
                  // ============================================
                  Positioned(
                    left: 20 * scale,
                    top: 256 * scale,
                    width: 350 * scale,
                    height: 457 * scale,
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius:
                            BorderRadius.circular(
                          8 * scale,
                        ),
                      ),
                    ),
                  ),

                  // Admin Profile
                  _settingsRow(
                    scale: scale,
                    top: 257,
                    height: 54,
                    icon: Icons.person_outline,
                    text: 'Admin Profile',
                    onTap: () {
                      _message(
                        'Admin Profile settings will be connected later.',
                      );
                    },
                  ),

                  // Cafe Information
                  _settingsRow(
                    scale: scale,
                    top: 311,
                    height: 51,
                    icon:
                        Icons.storefront_outlined,
                    text: 'Cafe Information',
                    onTap: () {
                      _message(
                        'Cafe Information will be connected later.',
                      );
                    },
                  ),

                  // Notification
                  _settingsRow(
                    scale: scale,
                    top: 362,
                    height: 53,
                    icon: Icons
                        .notifications_none_outlined,
                    text: 'Notification',
                    onTap: () {
                      _message(
                        'Notification settings will be connected later.',
                      );
                    },
                  ),

                  // Appearance
                  _settingsRow(
                    scale: scale,
                    top: 415,
                    height: 59,
                    icon:
                        Icons.palette_outlined,
                    text: 'Appearance',
                    onTap: () {
                      _message(
                        'Appearance settings will be connected later.',
                      );
                    },
                  ),

                  // Security
                  _settingsRow(
                    scale: scale,
                    top: 474,
                    height: 57,
                    icon:
                        Icons.security_outlined,
                    text: 'Security',
                    onTap: () {
                      _message(
                        'Security settings will be connected later.',
                      );
                    },
                  ),

                  // Backup & Data
                  _settingsRow(
                    scale: scale,
                    top: 531,
                    height: 60,
                    icon:
                        Icons.cloud_upload_outlined,
                    text: 'Backup & Data',
                    onTap: () {
                      _message(
                        'Backup & Data will be connected later.',
                      );
                    },
                  ),

                  // Help & Support
                  _settingsRow(
                    scale: scale,
                    top: 591,
                    height: 65,
                    icon:
                        Icons.help_outline,
                    text: 'Help & Support',
                    onTap: () {
                      _message(
                        'Help & Support will be connected later.',
                      );
                    },
                  ),

                  // About App
                  _settingsRow(
                    scale: scale,
                    top: 656,
                    height: 57,
                    icon:
                        Icons.info_outline,
                    text: 'About App',
                    showDivider: false,
                    onTap: () {
                      _message(
                        'About Caffiora will be connected later.',
                      );
                    },
                  ),

                  // ============================================
                  // LOG OUT BUTTON
                  // ============================================
                  Positioned(
                    left: 20 * scale,
                    top: 729 * scale,
                    width: 350 * scale,
                    height: 40 * scale,
                    child: GestureDetector(
                      behavior:
                          HitTestBehavior.opaque,
                      onTap: () {
  Navigator.pushAndRemoveUntil(
    context,
    MaterialPageRoute(
      builder: (context) => const AdminLoginScreen(),
    ),
    (route) => false,
  );
},
                      child: Container(
                        decoration: BoxDecoration(
                          color: _brown,
                          borderRadius:
                              BorderRadius.circular(
                            8 * scale,
                          ),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          'LOG OUT',
                          maxLines: 1,
                          softWrap: false,
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontWeight:
                                FontWeight.w400,
                            fontSize: 20 * scale,
                            height: 30 / 20,
                            letterSpacing:
                                1.6 * scale,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ),

                  // ============================================
                  // BOTTOM NAVIGATION
                  // ============================================
                  Positioned(
                    left: 0,
                    top: 784 * scale,
                    width: 390 * scale,
                    height: 60 * scale,
                    child: Container(
                      color: Colors.white,
                    ),
                  ),

                  // Profile active highlight
                  Positioned(
                    left: 325 * scale,
                    top: 793 * scale,
                    width: 44 * scale,
                    height: 26 * scale,
                    child: Container(
                      decoration: BoxDecoration(
                        color: _activeNav,
                        borderRadius:
                            BorderRadius.circular(
                          8 * scale,
                        ),
                      ),
                    ),
                  ),

                  // Dashboard
                  _bottomNavItem(
                    scale: scale,
                    centerX: 47,
                    icon:
                        Icons.dashboard_outlined,
                    label: 'Dashboard',
                    onTap: _openDashboard,
                  ),

                  // Management
                  _bottomNavItem(
                    scale: scale,
                    centerX: 133,
                    icon:
                        Icons.settings_outlined,
                    label: 'Management',
                    onTap: _openManagement,
                  ),

                  // Orders
                  _bottomNavItem(
                    scale: scale,
                    centerX: 203,
                    icon:
                        Icons.receipt_long_outlined,
                    label: 'Orders',
                    onTap: _openOrders,
                  ),

                  // Reports
                  _bottomNavItem(
                    scale: scale,
                    centerX: 272,
                    icon:
                        Icons.bar_chart_outlined,
                    label: 'Reports',
                    onTap: _openReports,
                  ),

                  // Profile
                  _bottomNavItem(
                    scale: scale,
                    centerX: 347,
                    icon:
                        Icons.account_circle_outlined,
                    label: 'Profile',
                    onTap: () {},
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  // ============================================================
  // SETTINGS ROW
  // ============================================================

  Widget _settingsRow({
    required double scale,
    required double top,
    required double height,
    required IconData icon,
    required String text,
    required VoidCallback onTap,
    bool showDivider = true,
  }) {
    return Positioned(
      left: 20 * scale,
      top: top * scale,
      width: 350 * scale,
      height: height * scale,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Stack(
          children: [
            // Icon
            Positioned(
              left: 13 * scale,
              top: ((height - 32) / 2) * scale,
              width: 32 * scale,
              height: 32 * scale,
              child: Icon(
                icon,
                size: 28 * scale,
                color: Colors.black,
              ),
            ),

            // Text
            Positioned(
              left: 69 * scale,
              top: ((height - 21) / 2) * scale,
              width: 190 * scale,
              height: 21 * scale,
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  text,
                  maxLines: 1,
                  softWrap: false,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontWeight:
                        FontWeight.w400,
                    fontSize: 14 * scale,
                    height: 21 / 14,
                    letterSpacing:
                        1.12 * scale,
                    color: _textBrown,
                  ),
                ),
              ),
            ),

            // Arrow
            Positioned(
              right: 15 * scale,
              top: ((height - 24) / 2) * scale,
              width: 24 * scale,
              height: 24 * scale,
              child: Icon(
                Icons.chevron_right,
                size: 27 * scale,
                color: Colors.black,
              ),
            ),

            // Divider
            if (showDivider)
              Positioned(
                left: 13 * scale,
                right: 13 * scale,
                bottom: 0,
                height: 1 * scale,
                child: Container(
                  color: _divider,
                ),
              ),
          ],
        ),
      ),
    );
  }

  // ============================================================
  // BOTTOM NAV ITEM
  // ============================================================

  Widget _bottomNavItem({
    required double scale,
    required double centerX,
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return Positioned(
      left: (centerX - 42) * scale,
      top: 789 * scale,
      width: 84 * scale,
      height: 51 * scale,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Column(
          children: [
            SizedBox(
              height: 4 * scale,
            ),
            Icon(
              icon,
              size: 26 * scale,
              color: Colors.black,
            ),
            SizedBox(
              height: 1 * scale,
            ),
            Text(
              label,
              maxLines: 1,
              softWrap: false,
              style: TextStyle(
                fontFamily: 'Poppins',
                fontWeight:
                    FontWeight.w300,
                fontSize: 10 * scale,
                height: 15 / 10,
                letterSpacing:
                    0.2 * scale,
                color: Colors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }
}