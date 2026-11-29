import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'admin_dashboard_screen.dart';
import 'admin_orders_screen.dart';
import 'admin_reports_screen.dart';
import 'admin_profile_screen.dart';

class AdminManagementScreen extends StatefulWidget {
  const AdminManagementScreen({super.key});

  @override
  State<AdminManagementScreen> createState() =>
      _AdminManagementScreenState();
}

class _AdminManagementScreenState
    extends State<AdminManagementScreen> {
  // ============================================================
  // COLORS
  // ============================================================

  static const MaterialColor _background =
      MaterialColor(0xFFF3E9D8, {});

  static const MaterialColor _logoBrown =
      MaterialColor(0xFF3B2418, {});

  static const MaterialColor _textBrown =
      MaterialColor(0xFF452B19, {});

  static const MaterialColor _headerBorder =
      MaterialColor(0xFFA58D7A, {});

  static const MaterialColor _iconBackground =
      MaterialColor(0xFFF3DCCB, {});

  static const MaterialColor _description =
      MaterialColor(0xCC452B19, {});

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
                          color: _logoBrown,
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

                  // ==================================================
                  // PAGE TITLE
                  // ==================================================
                  Positioned(
                    left: 9 * scale,
                    top: 104 * scale,
                    width: 212 * scale,
                    height: 45 * scale,
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Management',
                        maxLines: 1,
                        softWrap: false,
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontWeight:
                              FontWeight.w500,
                          fontSize: 30 * scale,
                          height: 45 / 30,
                          letterSpacing:
                              0.6 * scale,
                          color: _textBrown,
                        ),
                      ),
                    ),
                  ),

                  Positioned(
                    left: 9 * scale,
                    top: 149 * scale,
                    width: 260 * scale,
                    height: 24 * scale,
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Control your cafe operations',
                        maxLines: 1,
                        softWrap: false,
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontWeight:
                              FontWeight.w300,
                          fontSize: 16 * scale,
                          height: 24 / 16,
                          letterSpacing:
                              0.32 * scale,
                          color: _textBrown,
                        ),
                      ),
                    ),
                  ),

                  // ==================================================
                  // ROW 1
                  // ==================================================

                  // Manage Products
                  _managementCard(
                    scale: scale,
                    left: 8,
                    top: 199,
                    icon: Icons.inventory_2_outlined,
                    title: 'Manage\nProducts',
                    description:
                        'Add, edit and remove\nproducts',
                    onTap: () {
                      _message(
                        'Manage Products will be connected later.',
                      );
                    },
                  ),

                  // Manage Categories
                  _managementCard(
                    scale: scale,
                    left: 200,
                    top: 199,
                    icon: Icons.category_outlined,
                    title: 'Manage\nCategories',
                    description:
                        'Organize menu\nsections',
                    onTap: () {
                      _message(
                        'Manage Categories will be connected later.',
                      );
                    },
                  ),

                  // ==================================================
                  // ROW 2
                  // ==================================================

                  // Manage Customers
                  _managementCard(
                    scale: scale,
                    left: 8,
                    top: 396,
                    icon: Icons.group,
                    title: 'Manage\nCustomers',
                    description:
                        'View customer details',
                    onTap: () {
                      _message(
                        'Manage Customers will be connected later.',
                      );
                    },
                  ),

                  // Manage Staff
                  _managementCard(
                    scale: scale,
                    left: 200,
                    top: 396,
                    icon:
                        Icons.badge_outlined,
                    title: 'Manage\nStaff',
                    description:
                        'Manage cafe\nEmployees',
                    onTap: () {
                      _message(
                        'Manage Staff will be connected later.',
                      );
                    },
                  ),

                  // ==================================================
                  // ROW 3
                  // ==================================================

                  // Inventory
                  _managementCard(
                    scale: scale,
                    left: 8,
                    top: 593,
                    icon: Icons.inventory_2,
                    title: 'Inventory',
                    description:
                        'Track stock availability',
                    onTap: () {
                      _message(
                        'Admin Inventory management will be connected later.',
                      );
                    },
                  ),

                  // Pricing
                  _managementCard(
                    scale: scale,
                    left: 200,
                    top: 593,
                    icon:
                        Icons.price_change_outlined,
                    title: 'Pricing',
                    description:
                        'Update product\npricing & discounts',
                    onTap: () {
                      _message(
                        'Pricing management will be connected later.',
                      );
                    },
                  ),

                  // ==================================================
                  // BOTTOM NAVIGATION BACKGROUND
                  // ==================================================
                  Positioned(
                    left: 0,
                    top: 784 * scale,
                    width: 390 * scale,
                    height: 60 * scale,
                    child: Container(
                      color: Colors.white,
                    ),
                  ),

                  // Management active highlight
                  Positioned(
                    left: 111 * scale,
                    top: 795 * scale,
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
                    onTap: () {},
                  ),

                  // Orders
                  _bottomNavItem(
                    scale: scale,
                    centerX: 203,
                    icon:
                        Icons.receipt_long_outlined,
                    label: 'Orders',
                    onTap: () {
  Navigator.pushReplacement(
    context,
    MaterialPageRoute(
      builder: (context) =>
          const AdminOrdersScreen(),
    ),
  );
},
                  ),

                  // Reports
                  _bottomNavItem(
                    scale: scale,
                    centerX: 272,
                    icon:
                        Icons.bar_chart_outlined,
                    label: 'Reports',
                    onTap: () {
  Navigator.pushReplacement(
    context,
    MaterialPageRoute(
      builder: (context) => const AdminReportsScreen(),
    ),
  );
},
                  ),

                  // Profile
                  _bottomNavItem(
                    scale: scale,
                    centerX: 347,
                    icon:
                        Icons.account_circle_outlined,
                    label: 'Profile',
                    onTap: () {
  Navigator.pushReplacement(
    context,
    MaterialPageRoute(
      builder: (context) => const AdminProfileScreen(),
    ),
  );
},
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
  // MANAGEMENT CARD
  // ============================================================

  Widget _managementCard({
    required double scale,
    required double left,
    required double top,
    required IconData icon,
    required String title,
    required String description,
    required VoidCallback onTap,
  }) {
    return Positioned(
      left: left * scale,
      top: top * scale,
      width: 181 * scale,
      height: 170 * scale,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius:
                BorderRadius.circular(
              16 * scale,
            ),
          ),
          child: Stack(
            children: [
              // Icon background
              Positioned(
                left: 8 * scale,
                top: 10 * scale,
                width: 44 * scale,
                height: 44 * scale,
                child: Container(
                  decoration: BoxDecoration(
                    color: _iconBackground,
                    borderRadius:
                        BorderRadius.circular(
                      8 * scale,
                    ),
                  ),
                  alignment: Alignment.center,
                  child: Icon(
                    icon,
                    size: 30 * scale,
                    color: Colors.black,
                  ),
                ),
              ),

              // Title
              Positioned(
                left: 69 * scale,
                top: 7 * scale,
                width: 105 * scale,
                height: 58 * scale,
                child: Align(
                  alignment:
                      Alignment.topLeft,
                  child: Text(
                    title,
                    maxLines: 2,
                    softWrap: true,
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontWeight:
                          FontWeight.w400,
                      fontSize: 18 * scale,
                      height: 27 / 18,
                      color: Colors.black,
                    ),
                  ),
                ),
              ),

              // Description
              Positioned(
                left: 8 * scale,
                top: 88 * scale,
                width: 164 * scale,
                height: 45 * scale,
                child: Align(
                  alignment:
                      Alignment.topLeft,
                  child: Text(
                    description,
                    maxLines: 2,
                    softWrap: true,
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontWeight:
                          FontWeight.w300,
                      fontSize: 14 * scale,
                      height: 21 / 14,
                      letterSpacing:
                          0.28 * scale,
                      color: _description,
                    ),
                  ),
                ),
              ),

              // Arrow
              Positioned(
                right: 7 * scale,
                bottom: 8 * scale,
                width: 22 * scale,
                height: 22 * scale,
                child: Icon(
                  Icons.arrow_forward,
                  size: 20 * scale,
                  color: Colors.black,
                ),
              ),
            ],
          ),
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
      top: 788 * scale,
      width: 84 * scale,
      height: 51 * scale,
      child: GestureDetector(
        behavior:
            HitTestBehavior.opaque,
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