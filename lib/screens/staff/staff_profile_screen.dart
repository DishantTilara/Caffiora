import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'staff_dashboard_screen.dart';
import 'staff_orders_screen.dart';
import 'staff_inventory_screen.dart';
import 'staff_login_screen.dart';

class StaffProfileScreen extends StatefulWidget {
  const StaffProfileScreen({super.key});

  @override
  State<StaffProfileScreen> createState() => _StaffProfileScreenState();
}

class _StaffProfileScreenState extends State<StaffProfileScreen> {
  // ============================================================
  // COLORS
  // ============================================================

  static const MaterialColor _background = MaterialColor(0xFFF3E9D8, {});

  static const MaterialColor _brown = MaterialColor(0xFF3B2418, {});

  static const MaterialColor _headerBorder = MaterialColor(0xFFA58D7A, {});

  static const MaterialColor _divider = MaterialColor(0x996F4E37, {});

  static const MaterialColor _activeNav = MaterialColor(0xFFD5C6B5, {});

  static const MaterialColor _logoutRed = MaterialColor(0xFFFF383C, {});

  @override
  void initState() {
    super.initState();

    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
  }

  void _message(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          duration: const Duration(milliseconds: 900),
        ),
      );
  }

  void _openDashboard() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const StaffDashboardScreen()),
    );
  }

  void _openOrders() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const StaffOrdersScreen()),
    );
  }

  void _openInventory() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const StaffInventoryScreen()),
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
              final double scale = constraints.maxWidth / 390;

              return Stack(
                children: [
                  // ==================================================
                  // HEADER
                  // ==================================================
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
                    top: 47 * scale,
                    width: 220 * scale,
                    height: 43 * scale,
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'CAFFIORA',
                        maxLines: 1,
                        softWrap: false,
                        style: TextStyle(
                          fontFamily: 'Cormorant Garamond',
                          fontWeight: FontWeight.w600,
                          fontSize: 34 * scale,
                          height: 41 / 34,
                          letterSpacing: 2.72 * scale,
                          color: _brown,
                        ),
                      ),
                    ),
                  ),

                  // Notification
                  Positioned(
                    left: 344 * scale,
                    top: 54 * scale,
                    width: 30 * scale,
                    height: 30 * scale,
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () {
                        _message('Notifications will be connected later.');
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
                          Icons.notifications_none_outlined,
                          size: 22 * scale,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ),

                  // ==================================================
                  // PROFILE CARD
                  // ==================================================
                  Positioned(
                    left: 20 * scale,
                    top: 114 * scale,
                    width: 350 * scale,
                    height: 194 * scale,
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12 * scale),
                      ),
                    ),
                  ),

                  // Profile icon
                  Positioned(
                    left: 38 * scale,
                    top: 131 * scale,
                    width: 70 * scale,
                    height: 70 * scale,
                    child: Icon(
                      Icons.account_circle,
                      size: 70 * scale,
                      color: const MaterialColor(0xFF1D1B20, {}),
                    ),
                  ),

                  // Marco Valente
                  Positioned(
                    left: 113 * scale,
                    top: 137 * scale,
                    width: 240 * scale,
                    height: 39 * scale,
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Marco Valente',
                        maxLines: 1,
                        softWrap: false,
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w500,
                          fontSize: 26 * scale,
                          height: 39 / 26,
                          letterSpacing: 2.08 * scale,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ),

                  // Senior Barista
                  Positioned(
                    left: 113 * scale,
                    top: 180 * scale,
                    width: 200 * scale,
                    height: 30 * scale,
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Senior Barista',
                        maxLines: 1,
                        softWrap: false,
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w400,
                          fontSize: 20 * scale,
                          height: 30 / 20,
                          letterSpacing: 1.6 * scale,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ),

                  // Divider
                  Positioned(
                    left: 35 * scale,
                    top: 224 * scale,
                    width: 320 * scale,
                    height: 1 * scale,
                    child: Container(color: _divider),
                  ),

                  // Employee ID title
                  Positioned(
                    left: 40 * scale,
                    top: 238 * scale,
                    width: 111 * scale,
                    height: 24 * scale,
                    child: Text(
                      'EMPLOYEE ID',
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      softWrap: false,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w500,
                        fontSize: 16 * scale,
                        height: 24 / 16,
                        letterSpacing: 1.28 * scale,
                        color: Colors.black,
                      ),
                    ),
                  ),

                  // Employee ID
                  Positioned(
                    left: 57 * scale,
                    top: 262 * scale,
                    width: 90 * scale,
                    height: 24 * scale,
                    child: Text(
                      'CF - 002',
                      textAlign: TextAlign.left,
                      maxLines: 1,
                      softWrap: false,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w400,
                        fontSize: 16 * scale,
                        height: 24 / 16,
                        letterSpacing: 1.28 * scale,
                        color: Colors.black,
                      ),
                    ),
                  ),

                  // Shift Timing title
                  Positioned(
                    left: 216 * scale,
                    top: 238 * scale,
                    width: 117 * scale,
                    height: 24 * scale,
                    child: Text(
                      'SHIFT TIMING',
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      softWrap: false,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w500,
                        fontSize: 16 * scale,
                        height: 24 / 16,
                        letterSpacing: 1.28 * scale,
                        color: Colors.black,
                      ),
                    ),
                  ),

                  // Shift time
                  Positioned(
                    left: 207 * scale,
                    top: 262 * scale,
                    width: 145 * scale,
                    height: 24 * scale,
                    child: Text(
                      '08:00 - 16:00',
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      softWrap: false,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w400,
                        fontSize: 16 * scale,
                        height: 24 / 16,
                        letterSpacing: 1.28 * scale,
                        color: Colors.black,
                      ),
                    ),
                  ),

                  // ==================================================
                  // ACCOUNT SETTINGS TITLE
                  // ==================================================
                  Positioned(
                    left: 20 * scale,
                    top: 322 * scale,
                    width: 178 * scale,
                    height: 24 * scale,
                    child: Text(
                      'ACCOUNT SETTINGS',
                      maxLines: 1,
                      softWrap: false,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w500,
                        fontSize: 16 * scale,
                        height: 24 / 16,
                        letterSpacing: 1.28 * scale,
                        color: Colors.black,
                      ),
                    ),
                  ),

                  // ==================================================
                  // SETTINGS CARD
                  // ==================================================
                  Positioned(
                    left: 20 * scale,
                    top: 366 * scale,
                    width: 350 * scale,
                    height: 400 * scale,
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12 * scale),
                      ),
                    ),
                  ),

                  // Personal Info
                  _settingsRow(
                    scale: scale,
                    top: 377,
                    height: 63,
                    icon: Icons.person_outline,
                    text: 'Personal Info',
                    onTap: () {
                      _message('Personal Info will be connected later.');
                    },
                  ),

                  // Divider 1
                  _dividerLine(scale: scale, top: 440),

                  // Notification Box
                  _settingsRow(
                    scale: scale,
                    top: 441,
                    height: 76,
                    icon: Icons.notifications_none_outlined,
                    text: 'Notification Box',
                    onTap: () {
                      _message('Notification Box will be connected later.');
                    },
                  ),

                  // Divider 2
                  _dividerLine(scale: scale, top: 517),

                  // Work Schedule
                  _settingsRow(
                    scale: scale,
                    top: 518,
                    height: 84,
                    icon: Icons.calendar_month_outlined,
                    text: 'Work Schedule',
                    onTap: () {
                      _message('Work Schedule will be connected later.');
                    },
                  ),

                  // Divider 3
                  _dividerLine(scale: scale, top: 602),

                  // Help
                  _settingsRow(
                    scale: scale,
                    top: 603,
                    height: 74,
                    icon: Icons.help_outline,
                    text: 'Help',
                    onTap: () {
                      _message('Help will be connected later.');
                    },
                  ),

                  // Divider 4
                  _dividerLine(scale: scale, top: 677),

                  // Logout
                  Positioned(
                    left: 20 * scale,
                    top: 678 * scale,
                    width: 350 * scale,
                    height: 88 * scale,
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () {
  Navigator.pushAndRemoveUntil(
    context,
    MaterialPageRoute(
      builder: (context) => const StaffLoginScreen(),
    ),
    (route) => false,
  );
},
                      child: Stack(
                        children: [
                          Positioned(
                            left: 16 * scale,
                            top: 20 * scale,
                            width: 32 * scale,
                            height: 32 * scale,
                            child: Icon(
                              Icons.logout,
                              size: 28 * scale,
                              color: Colors.black,
                            ),
                          ),
                          Positioned(
                            left: 71 * scale,
                            top: 21 * scale,
                            width: 100 * scale,
                            height: 30 * scale,
                            child: Align(
                              alignment: Alignment.centerLeft,
                              child: Text(
                                'Log Out',
                                maxLines: 1,
                                style: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontWeight: FontWeight.w400,
                                  fontSize: 16 * scale,
                                  height: 24 / 16,
                                  letterSpacing: 1.28 * scale,
                                  color: _logoutRed,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // ==================================================
                  // BOTTOM NAV BACKGROUND
                  // ==================================================
                  Positioned(
                    left: 0,
                    top: 784 * scale,
                    width: 390 * scale,
                    height: 60 * scale,
                    child: Container(color: Colors.white),
                  ),

                  // Profile active background
                  Positioned(
                    left: 319.25 * scale,
                    top: 792 * scale,
                    width: 44 * scale,
                    height: 26 * scale,
                    child: Container(
                      decoration: BoxDecoration(
                        color: _activeNav,
                        borderRadius: BorderRadius.circular(8 * scale),
                      ),
                    ),
                  ),

                  // Dashboard
                  _bottomNavItem(
                    scale: scale,
                    centerX: 48.75,
                    icon: Icons.dashboard_outlined,
                    label: 'Dashboard',
                    onTap: _openDashboard,
                  ),

                  // Orders
                  _bottomNavItem(
                    scale: scale,
                    centerX: 146.25,
                    icon: Icons.receipt_long_outlined,
                    label: 'Orders',
                    onTap: _openOrders,
                  ),

                  // Inventory
                  _bottomNavItem(
                    scale: scale,
                    centerX: 243.75,
                    icon: Icons.inventory_2_outlined,
                    label: 'Inventory',
                    onTap: _openInventory,
                  ),

                  // Profile
                  _bottomNavItem(
                    scale: scale,
                    centerX: 341.25,
                    icon: Icons.account_circle_outlined,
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
            Positioned(
              left: 14 * scale,
              top: ((height - 32) / 2) * scale,
              width: 32 * scale,
              height: 32 * scale,
              child: Icon(icon, size: 28 * scale, color: Colors.black),
            ),
            Positioned(
              left: 71 * scale,
              top: ((height - 24) / 2) * scale,
              width: 200 * scale,
              height: 24 * scale,
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  text,
                  maxLines: 1,
                  softWrap: false,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w400,
                    fontSize: 16 * scale,
                    height: 24 / 16,
                    letterSpacing: 1.28 * scale,
                    color: Colors.black,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ============================================================
  // DIVIDER
  // ============================================================

  Widget _dividerLine({required double scale, required double top}) {
    return Positioned(
      left: 35 * scale,
      top: top * scale,
      width: 320 * scale,
      height: 1 * scale,
      child: Container(color: _divider),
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
      left: (centerX - 40) * scale,
      top: 784 * scale,
      width: 80 * scale,
      height: 60 * scale,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Column(
          children: [
            SizedBox(height: 8 * scale),
            Icon(icon, size: 26 * scale, color: Colors.black),
            SizedBox(height: 1 * scale),
            Text(
              label,
              maxLines: 1,
              softWrap: false,
              style: TextStyle(
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w300,
                fontSize: 10 * scale,
                height: 15 / 10,
                letterSpacing: 0.2 * scale,
                color: Colors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
