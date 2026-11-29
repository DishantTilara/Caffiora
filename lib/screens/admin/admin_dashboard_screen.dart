import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'admin_management_screen.dart';
import 'admin_orders_screen.dart';
import 'admin_reports_screen.dart';
import 'admin_profile_screen.dart';

class AdminDashboardScreen extends StatefulWidget {
  const AdminDashboardScreen({super.key});

  @override
  State<AdminDashboardScreen> createState() =>
      _AdminDashboardScreenState();
}

class _AdminDashboardScreenState
    extends State<AdminDashboardScreen> {
  static const MaterialColor _background =
      MaterialColor(0xFFF3E9D8, {});

  static const MaterialColor _brown =
      MaterialColor(0xFF452B19, {});

  static const MaterialColor _logoBrown =
      MaterialColor(0xFF3B2418, {});

  static const MaterialColor _headerBorder =
      MaterialColor(0xFFA58D7A, {});

  static const MaterialColor _black70 =
      MaterialColor(0xB3000000, {});

  static const MaterialColor _black60 =
      MaterialColor(0x99000000, {});

  static const MaterialColor _icon65 =
      MaterialColor(0xA6000000, {});

  static const MaterialColor _productDivider =
      MaterialColor(0xFFE4CEBD, {});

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
                          color: _logoBrown,
                        ),
                      ),
                    ),
                  ),

                  // Notification button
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
                  // WELCOME
                  // ============================================
                  Positioned(
                    left: 10 * scale,
                    top: 104 * scale,
                    width: 210 * scale,
                    height: 24 * scale,
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Welcome Back, Admin',
                        maxLines: 1,
                        softWrap: false,
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontWeight:
                              FontWeight.w600,
                          fontSize: 16 * scale,
                          height: 24 / 16,
                          letterSpacing:
                              0.32 * scale,
                          color: _brown,
                        ),
                      ),
                    ),
                  ),

                  Positioned(
                    left: 10 * scale,
                    top: 125 * scale,
                    width: 250 * scale,
                    height: 21 * scale,
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Here’s your cafe overview today',
                        maxLines: 1,
                        softWrap: false,
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontWeight:
                              FontWeight.w300,
                          fontSize: 14 * scale,
                          height: 21 / 14,
                          letterSpacing:
                              0.28 * scale,
                          color: _brown,
                        ),
                      ),
                    ),
                  ),

                  // ============================================
                  // OVERVIEW CARDS
                  // ============================================

                  // Today's Sales
                  _overviewCard(
                    scale: scale,
                    left: 6,
                    top: 157,
                    title: 'TODAY’S SALES',
                    value: '₹24,550',
                    icon: null,
                  ),

                  // Today's Orders
                  _overviewCard(
                    scale: scale,
                    left: 202,
                    top: 157,
                    title: 'TODAY’S ORDERS',
                    value: '98',
                    icon:
                        Icons.shopping_bag,
                  ),

                  // Revenue
                  _overviewCard(
                    scale: scale,
                    left: 6,
                    top: 328,
                    title: 'REVENUE',
                    value: '₹8.19L',
                    icon:
                        Icons.account_balance_wallet_outlined,
                  ),

                  // Active Users
                  _overviewCard(
                    scale: scale,
                    left: 202,
                    top: 328,
                    title: 'ACTIVE USERS',
                    value: '2489',
                    icon: Icons.group,
                  ),

                  // ============================================
                  // TOP PRODUCTS CARD
                  // ============================================
                  Positioned(
                    left: 9 * scale,
                    top: 505 * scale,
                    width: 372 * scale,
                    height: 259 * scale,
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

                  // Top Products
                  Positioned(
                    left: 20 * scale,
                    top: 513 * scale,
                    width: 120 * scale,
                    height: 21 * scale,
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Top Products',
                        maxLines: 1,
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontWeight:
                              FontWeight.w500,
                          fontSize: 14 * scale,
                          height: 21 / 14,
                          letterSpacing:
                              0.28 * scale,
                          color: _brown,
                        ),
                      ),
                    ),
                  ),

                  // ============================================
                  // PRODUCT 1 - ITALIAN ROAST
                  // ============================================
                  _productImage(
                    scale: scale,
                    left: 18,
                    top: 538,
                    asset:
                        'lib/assets/images/italian_roast.png',
                  ),

                  _productName(
                    scale: scale,
                    top: 538,
                    text: 'Italian Roast',
                  ),

                  _productSubtitle(
                    scale: scale,
                    top: 576,
                    text: 'Most Favorites',
                  ),

                  _productPrice(
                    scale: scale,
                    top: 540,
                    text: '₹249',
                  ),

                  // Divider
                  _productDividerLine(
                    scale: scale,
                    top: 610,
                  ),

                  // ============================================
                  // PRODUCT 2 - VELVET ESPRESSO
                  // ============================================
                  _productImage(
                    scale: scale,
                    left: 18,
                    top: 619,
                    asset:
                        'lib/assets/images/velvet_espresso.png',
                  ),

                  _productName(
                    scale: scale,
                    top: 624,
                    text: 'Velvet Espresso',
                  ),

                  _productSubtitle(
                    scale: scale,
                    top: 658,
                    text: 'Best Seller',
                  ),

                  _productPrice(
                    scale: scale,
                    top: 626,
                    text: '₹279',
                  ),

                  // Divider
                  _productDividerLine(
                    scale: scale,
                    top: 692,
                  ),

                  // ============================================
                  // PRODUCT 3 - ICED MATCHA
                  // ============================================
                  _productImage(
                    scale: scale,
                    left: 18,
                    top: 700,
                    asset:
                        'lib/assets/images/iced_matcha.png',
                  ),

                  _productName(
                    scale: scale,
                    top: 694,
                    text: 'Iced Matcha',
                  ),

                  _productSubtitle(
                    scale: scale,
                    top: 730,
                    text: 'New Arrival',
                  ),

                  _productPrice(
                    scale: scale,
                    top: 696,
                    text: '₹349',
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

                  // Active Dashboard highlight
                  Positioned(
                    left: 25 * scale,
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
                    onTap: () {},
                  ),

                  // Management
                  _bottomNavItem(
                    scale: scale,
                    centerX: 133,
                    icon:
                        Icons.settings_outlined,
                    label: 'Management',
                    onTap: () {
  Navigator.pushReplacement(
    context,
    MaterialPageRoute(
      builder: (context) =>
          const AdminManagementScreen(),
    ),
  );
},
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
      builder: (context) => const AdminOrdersScreen(),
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
  // OVERVIEW CARD
  // ============================================================

  Widget _overviewCard({
    required double scale,
    required double left,
    required double top,
    required String title,
    required String value,
    required IconData? icon,
  }) {
    return Positioned(
      left: left * scale,
      top: top * scale,
      width: 181 * scale,
      height: 160 * scale,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius:
              BorderRadius.circular(
            8 * scale,
          ),
        ),
        child: Stack(
          children: [
            Positioned(
              left: 11 * scale,
              top: 10 * scale,
              width: 155 * scale,
              height: 21 * scale,
              child: Align(
                alignment:
                    Alignment.centerLeft,
                child: Text(
                  title,
                  maxLines: 1,
                  softWrap: false,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontWeight:
                        FontWeight.w400,
                    fontSize: 14 * scale,
                    height: 21 / 14,
                    letterSpacing:
                        0.28 * scale,
                    color: _black70,
                  ),
                ),
              ),
            ),

            Positioned(
              left: 11 * scale,
              top: 42 * scale,
              width: 150 * scale,
              height: 39 * scale,
              child: Align(
                alignment:
                    Alignment.centerLeft,
                child: Text(
                  value,
                  maxLines: 1,
                  softWrap: false,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontWeight:
                        FontWeight.w300,
                    fontSize: 26 * scale,
                    height: 39 / 26,
                    letterSpacing:
                        0.52 * scale,
                    color: _brown,
                  ),
                ),
              ),
            ),

            if (icon != null)
              Positioned(
                left: 11 * scale,
                top: 108 * scale,
                width: 30 * scale,
                height: 30 * scale,
                child: Icon(
                  icon,
                  size: 26 * scale,
                  color: _icon65,
                ),
              ),
          ],
        ),
      ),
    );
  }

  // ============================================================
  // PRODUCT IMAGE
  // ============================================================

  Widget _productImage({
    required double scale,
    required double left,
    required double top,
    required String asset,
  }) {
    return Positioned(
      left: left * scale,
      top: top * scale,
      width: 60 * scale,
      height: 60 * scale,
      child: ClipRRect(
        borderRadius:
            BorderRadius.circular(
          12 * scale,
        ),
        child: Image.asset(
          asset,
          fit: BoxFit.cover,
        ),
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
      left: 92 * scale,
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
      left: 92 * scale,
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
  // PRODUCT DIVIDER
  // ============================================================

  Widget _productDividerLine({
    required double scale,
    required double top,
  }) {
    return Positioned(
      left: 13 * scale,
      top: top * scale,
      width: 364 * scale,
      height: 1 * scale,
      child: Container(
        color: _productDivider,
      ),
    );
  }

  // ============================================================
  // BOTTOM NAVIGATION ITEM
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