import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'admin_dashboard_screen.dart';
import 'admin_management_screen.dart';
import 'admin_orders_screen.dart';
import 'admin_profile_screen.dart';

class AdminReportsScreen extends StatefulWidget {
  const AdminReportsScreen({super.key});

  @override
  State<AdminReportsScreen> createState() => _AdminReportsScreenState();
}

class _AdminReportsScreenState extends State<AdminReportsScreen> {
  // ============================================================
  // COLORS
  // ============================================================

  static const MaterialColor _background = MaterialColor(0xFFF3E9D8, {});

  static const MaterialColor _brown = MaterialColor(0xFF452B19, {});

  static const MaterialColor _logoBrown = MaterialColor(0xFF3B2418, {});

  static const MaterialColor _revenueBrown = MaterialColor(0xFF5D3F2A, {});

  static const MaterialColor _headerBorder = MaterialColor(0xFFA58D7A, {});

  static const MaterialColor _black60 = MaterialColor(0x99000000, {});

  static const MaterialColor _productDivider = MaterialColor(0xFFE4CEBD, {});

  static const MaterialColor _activeNav = MaterialColor(0xFFD0AE9B, {});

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
      MaterialPageRoute(builder: (context) => const AdminDashboardScreen()),
    );
  }

  void _openManagement() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const AdminManagementScreen()),
    );
  }

  void _openOrders() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const AdminOrdersScreen()),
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
                  // ============================================
                  // HEADER
                  // ============================================
                  Positioned(
                    left: 0,
                    top: 44 * scale,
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
                          color: _logoBrown,
                        ),
                      ),
                    ),
                  ),

                  // Notification
                  Positioned(
                    left: 345 * scale,
                    top: 54 * scale,
                    width: 30 * scale,
                    height: 30 * scale,
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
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
                          Icons.notifications_none_outlined,
                          size: 22 * scale,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ),

                  // ============================================
                  // TITLE
                  // ============================================
                  Positioned(
                    left: 12 * scale,
                    top: 105 * scale,
                    width: 120 * scale,
                    height: 45 * scale,
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Reports',
                        maxLines: 1,
                        softWrap: false,
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w500,
                          fontSize: 30 * scale,
                          height: 45 / 30,
                          letterSpacing: 0.6 * scale,
                          color: _brown,
                        ),
                      ),
                    ),
                  ),

                  Positioned(
                    left: 12 * scale,
                    top: 150 * scale,
                    width: 329 * scale,
                    height: 24 * scale,
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Your business performance at a glance.',
                        maxLines: 1,
                        softWrap: false,
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w300,
                          fontSize: 16 * scale,
                          height: 24 / 16,
                          letterSpacing: 0.32 * scale,
                          color: _brown,
                        ),
                      ),
                    ),
                  ),

                  // ============================================
                  // TOTAL REVENUE CARD
                  // ============================================
                  Positioned(
                    left: 20 * scale,
                    top: 187 * scale,
                    width: 351 * scale,
                    height: 201 * scale,
                    child: Container(
                      decoration: BoxDecoration(
                        color: _revenueBrown,
                        borderRadius: BorderRadius.circular(14 * scale),
                      ),
                    ),
                  ),

                  Positioned(
                    left: 37 * scale,
                    top: 204 * scale,
                    width: 123 * scale,
                    height: 24 * scale,
                    child: Text(
                      'TOTAL REVENUE',
                      maxLines: 1,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w400,
                        fontSize: 16 * scale,
                        height: 24 / 16,
                        letterSpacing: 0.32 * scale,
                        color: Colors.white,
                      ),
                    ),
                  ),

                  // ₹8,19,350
                  Positioned(
                    left: 37 * scale,
                    top: 243 * scale,
                    width: 280 * scale,
                    height: 54 * scale,
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        '₹8,19,350',
                        maxLines: 1,
                        softWrap: false,
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w600,
                          fontSize: 36 * scale,
                          height: 54 / 36,
                          letterSpacing: 3.6 * scale,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),

                  // Revenue divider
                  Positioned(
                    left: 50 * scale,
                    top: 312 * scale,
                    width: 290 * scale,
                    height: 1 * scale,
                    child: Container(color: Colors.white),
                  ),

                  // TODAY
                  _revenuePeriod(
                    scale: scale,
                    centerX: 67,
                    title: 'TODAY',
                    amount: '₹24,550',
                  ),

                  // WEEKLY
                  _revenuePeriod(
                    scale: scale,
                    centerX: 190,
                    title: 'WEEKLY',
                    amount: '₹98,850',
                  ),

                  // MONTHLY
                  _revenuePeriod(
                    scale: scale,
                    centerX: 314,
                    title: 'MONTHLY',
                    amount: '₹398,850',
                  ),

                  // ============================================
                  // ORDERS STAT CARD
                  // ============================================
                  Positioned(
                    left: 18 * scale,
                    top: 394 * scale,
                    width: 163 * scale,
                    height: 146 * scale,
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12 * scale),
                      ),
                    ),
                  ),

                  Positioned(
                    left: 30 * scale,
                    top: 409 * scale,
                    width: 30 * scale,
                    height: 30 * scale,
                    child: Icon(
                      Icons.shopping_cart_outlined,
                      size: 30 * scale,
                      color: Colors.black,
                    ),
                  ),

                  Positioned(
                    left: 26 * scale,
                    top: 469 * scale,
                    width: 100 * scale,
                    height: 27 * scale,
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Orders',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w400,
                          fontSize: 18 * scale,
                          height: 27 / 18,
                          letterSpacing: 0.36 * scale,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ),

                  Positioned(
                    left: 30 * scale,
                    top: 496 * scale,
                    width: 100 * scale,
                    height: 39 * scale,
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        '1,248',
                        maxLines: 1,
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w400,
                          fontSize: 26 * scale,
                          height: 39 / 26,
                          letterSpacing: 0.52 * scale,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ),

                  // ============================================
                  // CUSTOMERS STAT CARD
                  // ============================================
                  Positioned(
                    left: 206 * scale,
                    top: 394 * scale,
                    width: 163 * scale,
                    height: 146 * scale,
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12 * scale),
                      ),
                    ),
                  ),

                  Positioned(
                    left: 220 * scale,
                    top: 406 * scale,
                    width: 30 * scale,
                    height: 30 * scale,
                    child: Icon(
                      Icons.group,
                      size: 30 * scale,
                      color: Colors.black,
                    ),
                  ),

                  Positioned(
                    left: 217 * scale,
                    top: 465 * scale,
                    width: 120 * scale,
                    height: 27 * scale,
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Customers',
                        maxLines: 1,
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w400,
                          fontSize: 18 * scale,
                          height: 27 / 18,
                          letterSpacing: 0.36 * scale,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ),

                  Positioned(
                    left: 217 * scale,
                    top: 492 * scale,
                    width: 100 * scale,
                    height: 39 * scale,
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        '423',
                        maxLines: 1,
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w400,
                          fontSize: 26 * scale,
                          height: 39 / 26,
                          letterSpacing: 0.52 * scale,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ),

                  // ============================================
                  // TOP PRODUCTS
                  // ============================================
                  Positioned(
                    left: 10 * scale,
                    top: 572 * scale,
                    width: 372 * scale,
                    height: 192 * scale,
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8 * scale),
                      ),
                    ),
                  ),

                  Positioned(
                    left: 21 * scale,
                    top: 580 * scale,
                    width: 110 * scale,
                    height: 21 * scale,
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Top Products',
                        maxLines: 1,
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w500,
                          fontSize: 14 * scale,
                          height: 21 / 14,
                          letterSpacing: 0.28 * scale,
                          color: _brown,
                        ),
                      ),
                    ),
                  ),

                  // ============================================
                  // ITALIAN ROAST
                  // ============================================
                  _productImage(
                    scale: scale,
                    top: 605,
                    asset: 'lib/assets/images/italian_roast.png',
                  ),

                  _productName(scale: scale, top: 605, text: 'Italian Roast'),

                  _productSubtitle(
                    scale: scale,
                    top: 643,
                    text: 'Most Favorites',
                  ),

                  _productPrice(scale: scale, top: 607, text: '₹249'),

                  // Divider
                  Positioned(
                    left: 14 * scale,
                    top: 677 * scale,
                    width: 364 * scale,
                    height: 1 * scale,
                    child: Container(color: _productDivider),
                  ),

                  // ============================================
                  // VELVET ESPRESSO
                  // ============================================
                  _productImage(
                    scale: scale,
                    top: 686,
                    asset: 'lib/assets/images/velvet_espresso.png',
                  ),

                  _productName(scale: scale, top: 691, text: 'Velvet Espresso'),

                  _productSubtitle(scale: scale, top: 725, text: 'Best Seller'),

                  _productPrice(scale: scale, top: 693, text: '₹279'),

                  // ============================================
                  // BOTTOM NAVIGATION
                  // ============================================
                  Positioned(
                    left: 0,
                    top: 784 * scale,
                    width: 390 * scale,
                    height: 60 * scale,
                    child: Container(color: Colors.white),
                  ),

                  // Reports active highlight
                  Positioned(
                    left: 250 * scale,
                    top: 793 * scale,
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
                    centerX: 47,
                    icon: Icons.dashboard_outlined,
                    label: 'Dashboard',
                    onTap: _openDashboard,
                  ),

                  // Management
                  _bottomNavItem(
                    scale: scale,
                    centerX: 133,
                    icon: Icons.settings_outlined,
                    label: 'Management',
                    onTap: _openManagement,
                  ),

                  // Orders
                  _bottomNavItem(
                    scale: scale,
                    centerX: 203,
                    icon: Icons.receipt_long_outlined,
                    label: 'Orders',
                    onTap: _openOrders,
                  ),

                  // Reports
                  _bottomNavItem(
                    scale: scale,
                    centerX: 272,
                    icon: Icons.bar_chart_outlined,
                    label: 'Reports',
                    onTap: () {},
                  ),

                  // Profile
                  _bottomNavItem(
                    scale: scale,
                    centerX: 347,
                    icon: Icons.account_circle_outlined,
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
  // REVENUE PERIOD
  // ============================================================

  Widget _revenuePeriod({
    required double scale,
    required double centerX,
    required String title,
    required String amount,
  }) {
    return Positioned(
      left: (centerX - 55) * scale,
      top: 322 * scale,
      width: 110 * scale,
      height: 52 * scale,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            title,
            maxLines: 1,
            softWrap: false,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w400,
              fontSize: 16 * scale,
              height: 24 / 16,
              letterSpacing: 0.32 * scale,
              color: Colors.white,
            ),
          ),
          Text(
            amount,
            maxLines: 1,
            softWrap: false,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w500,
              fontSize: 17 * scale,
              height: 26 / 17,
              letterSpacing: 1.7 * scale,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // PRODUCT IMAGE
  // ============================================================

  Widget _productImage({
    required double scale,
    required double top,
    required String asset,
  }) {
    return Positioned(
      left: 19 * scale,
      top: top * scale,
      width: 60 * scale,
      height: 60 * scale,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12 * scale),
        child: Image.asset(asset, fit: BoxFit.cover),
      ),
    );
  }

  // ============================================================
  // PRODUCT NAME
  // ============================================================

  Widget _productName({
    required double scale,
    required double top,
    required String text,
  }) {
    return Positioned(
      left: 93 * scale,
      top: top * scale,
      width: 170 * scale,
      height: 29 * scale,
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          text,
          maxLines: 1,
          softWrap: false,
          style: TextStyle(
            fontFamily: 'Ponomar',
            fontWeight: FontWeight.w400,
            fontSize: 18 * scale,
            height: 29 / 18,
            letterSpacing: 0.36 * scale,
            color: Colors.black,
          ),
        ),
      ),
    );
  }

  // ============================================================
  // PRODUCT SUBTITLE
  // ============================================================

  Widget _productSubtitle({
    required double scale,
    required double top,
    required String text,
  }) {
    return Positioned(
      left: 93 * scale,
      top: top * scale,
      width: 150 * scale,
      height: 24 * scale,
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          text,
          maxLines: 1,
          softWrap: false,
          style: TextStyle(
            fontFamily: 'Ponomar',
            fontWeight: FontWeight.w400,
            fontSize: 15 * scale,
            height: 24 / 15,
            letterSpacing: 1.2 * scale,
            color: _black60,
          ),
        ),
      ),
    );
  }

  // ============================================================
  // PRODUCT PRICE
  // ============================================================

  Widget _productPrice({
    required double scale,
    required double top,
    required String text,
  }) {
    return Positioned(
      left: 320 * scale,
      top: top * scale,
      width: 50 * scale,
      height: 27 * scale,
      child: Text(
        text,
        textAlign: TextAlign.right,
        maxLines: 1,
        softWrap: false,
        style: TextStyle(
          fontFamily: 'Ponomar',
          fontWeight: FontWeight.w400,
          fontSize: 17 * scale,
          height: 27 / 17,
          letterSpacing: 0.34 * scale,
          color: _brown,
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
            SizedBox(height: 4 * scale),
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
