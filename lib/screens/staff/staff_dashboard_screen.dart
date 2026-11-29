import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'staff_orders_screen.dart';
import 'staff_profile_screen.dart';
import 'staff_inventory_screen.dart';

class StaffDashboardScreen extends StatefulWidget {
  const StaffDashboardScreen({super.key});

  @override
  State<StaffDashboardScreen> createState() =>
      _StaffDashboardScreenState();
}

class _StaffDashboardScreenState extends State<StaffDashboardScreen> {
  static const MaterialColor _background =
      MaterialColor(0xFFF3E9D8, {});

  static const MaterialColor _brown =
      MaterialColor(0xFF3B2418, {});

  static const MaterialColor _borderBrown =
      MaterialColor(0xFFA58D7A, {});

  static const MaterialColor _white =
      MaterialColor(0xFFFFFFFF, {});

  static const MaterialColor _black =
      MaterialColor(0xFF000000, {});

  static const MaterialColor _iconBlack =
      MaterialColor(0xFF1D1B20, {});

  static const MaterialColor _activeNav =
      MaterialColor(0xFFD0AE9B, {});

  static const MaterialColor _clockBackground =
      MaterialColor(0xFFF3DCCB, {});

  static const MaterialColor _green =
      MaterialColor(0xFF34C759, {});

  static const MaterialColor _greenBackground =
      MaterialColor(0x3334C759, {});

  bool _prepareCappuccino = false;
  bool _restockBeans = true;

  @override
  void initState() {
    super.initState();
    SystemChrome.setEnabledSystemUIMode(
      SystemUiMode.immersiveSticky,
    );
  }

  Widget _pos(
    double scale, {
    required double left,
    required double top,
    required double width,
    required double height,
    required Widget child,
  }) {
    return Positioned(
      left: left * scale,
      top: top * scale,
      width: width * scale,
      height: height * scale,
      child: child,
    );
  }

  TextStyle _style(
    double scale, {
    required String family,
    required double size,
    FontWeight weight = FontWeight.w400,
    MaterialColor color = _black,
    double letterSpacing = 0,
    double? height,
  }) {
    return TextStyle(
      fontFamily: family,
      fontSize: size * scale,
      fontWeight: weight,
      color: color,
      letterSpacing: letterSpacing * scale,
      height: height,
    );
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          duration: const Duration(milliseconds: 1000),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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

                  _pos(
                    scale,
                    left: 0,
                    top: 43,
                    width: 390,
                    height: 50,
                    child: Container(
                      decoration: BoxDecoration(
                        color: _white,
                        border: Border.all(
                          color: _borderBrown,
                          width: 0.7 * scale,
                        ),
                      ),
                    ),
                  ),

                  _pos(
                    scale,
                    left: 6,
                    top: 46,
                    width: 240,
                    height: 47,
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'CAFFIORA',
                        maxLines: 1,
                        style: _style(
                          scale,
                          family: 'Cormorant Garamond',
                          size: 34,
                          weight: FontWeight.w600,
                          color: _brown,
                          letterSpacing: 2.72,
                        ),
                      ),
                    ),
                  ),

                  // Notification circle
                  _pos(
                    scale,
                    left: 345,
                    top: 53,
                    width: 30,
                    height: 30,
                    child: InkWell(
                      borderRadius:
                          BorderRadius.circular(15 * scale),
                      onTap: () {
                        _showMessage(
                          'Notifications will be connected later.',
                        );
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: _black,
                            width: 1 * scale,
                          ),
                        ),
                        alignment: Alignment.center,
                        child: Icon(
                          Icons.notifications_none_outlined,
                          size: 21 * scale,
                          color: _iconBlack,
                        ),
                      ),
                    ),
                  ),

                  // ==================================================
                  // GREETING
                  // ==================================================

                  _pos(
                    scale,
                    left: 15,
                    top: 104,
                    width: 180,
                    height: 27,
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'GOOD MORNING',
                        maxLines: 1,
                        style: _style(
                          scale,
                          family: 'Poppins',
                          size: 18,
                          weight: FontWeight.w400,
                          letterSpacing: 0.36,
                          color: const MaterialColor(
                            0x99000000,
                            {},
                          ),
                        ),
                      ),
                    ),
                  ),

                  _pos(
                    scale,
                    left: 15,
                    top: 135,
                    width: 280,
                    height: 36,
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Welcome Back, Marco',
                        maxLines: 1,
                        style: _style(
                          scale,
                          family: 'Poppins',
                          size: 24,
                          weight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),

                  _pos(
                    scale,
                    left: 300,
                    top: 101,
                    width: 84,
                    height: 46,
                    child: Text(
                      'July 29\nThursday',
                      textAlign: TextAlign.right,
                      style: _style(
                        scale,
                        family: 'Poppins',
                        size: 15,
                        weight: FontWeight.w400,
                        letterSpacing: 0.30,
                        height: 1.47,
                        color: const MaterialColor(
                          0x99000000,
                          {},
                        ),
                      ),
                    ),
                  ),

                  // ==================================================
                  // CURRENT SHIFT
                  // ==================================================

                  _pos(
                    scale,
                    left: 20,
                    top: 200,
                    width: 350,
                    height: 88,
                    child: Container(
                      decoration: BoxDecoration(
                        color: _white,
                        borderRadius:
                            BorderRadius.circular(8 * scale),
                      ),
                    ),
                  ),

                  _pos(
                    scale,
                    left: 37,
                    top: 224,
                    width: 40,
                    height: 40,
                    child: Container(
                      decoration: const BoxDecoration(
                        color: _clockBackground,
                        shape: BoxShape.circle,
                      ),
                      alignment: Alignment.center,
                      child: Icon(
                        Icons.access_time,
                        size: 28 * scale,
                        color: _black,
                      ),
                    ),
                  ),

                  _pos(
                    scale,
                    left: 99,
                    top: 216,
                    width: 150,
                    height: 24,
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'CURRENT SHIFT',
                        maxLines: 1,
                        style: _style(
                          scale,
                          family: 'Poppins',
                          size: 16,
                        ),
                      ),
                    ),
                  ),

                  _pos(
                    scale,
                    left: 99,
                    top: 245,
                    width: 130,
                    height: 24,
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        '08:00 - 16:00',
                        maxLines: 1,
                        style: _style(
                          scale,
                          family: 'Poppins',
                          size: 16,
                          weight: FontWeight.w300,
                        ),
                      ),
                    ),
                  ),

                  _pos(
                    scale,
                    left: 275,
                    top: 228,
                    width: 85,
                    height: 36,
                    child: Container(
                      decoration: BoxDecoration(
                        color: _greenBackground,
                        borderRadius:
                            BorderRadius.circular(22 * scale),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        'Active',
                        style: _style(
                          scale,
                          family: 'Poppins',
                          size: 16,
                          weight: FontWeight.w500,
                          color: _green,
                        ),
                      ),
                    ),
                  ),

                  // ==================================================
                  // ORDERS ASSIGNED
                  // ==================================================

                  _pos(
                    scale,
                    left: 13,
                    top: 303,
                    width: 172,
                    height: 174,
                    child: Container(
                      decoration: BoxDecoration(
                        color: _white,
                        borderRadius:
                            BorderRadius.circular(8 * scale),
                      ),
                    ),
                  ),

                  _pos(
                    scale,
                    left: 31,
                    top: 317,
                    width: 38,
                    height: 38,
                    child: Icon(
                      Icons.badge_outlined,
                      size: 35 * scale,
                      color: _black,
                    ),
                  ),

                  _pos(
                    scale,
                    left: 37,
                    top: 368,
                    width: 70,
                    height: 54,
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        '28',
                        style: _style(
                          scale,
                          family: 'Poppins',
                          size: 36,
                          weight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),

                  _pos(
                    scale,
                    left: 37,
                    top: 428,
                    width: 130,
                    height: 21,
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Orders Assigned',
                        maxLines: 1,
                        style: _style(
                          scale,
                          family: 'Poppins',
                          size: 14,
                          weight: FontWeight.w300,
                        ),
                      ),
                    ),
                  ),

                  // ==================================================
                  // ORDERS COMPLETED
                  // ==================================================

                  _pos(
                    scale,
                    left: 212,
                    top: 303,
                    width: 172,
                    height: 174,
                    child: Container(
                      decoration: BoxDecoration(
                        color: _white,
                        borderRadius:
                            BorderRadius.circular(8 * scale),
                      ),
                    ),
                  ),

                  _pos(
                    scale,
                    left: 232,
                    top: 317,
                    width: 38,
                    height: 38,
                    child: Icon(
                      Icons.check_box_outlined,
                      size: 34 * scale,
                      color: _black,
                    ),
                  ),

                  _pos(
                    scale,
                    left: 228,
                    top: 368,
                    width: 70,
                    height: 54,
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        '22',
                        style: _style(
                          scale,
                          family: 'Poppins',
                          size: 36,
                          weight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),

                  _pos(
                    scale,
                    left: 231,
                    top: 428,
                    width: 145,
                    height: 21,
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Orders Completed',
                        maxLines: 1,
                        style: _style(
                          scale,
                          family: 'Poppins',
                          size: 14,
                          weight: FontWeight.w300,
                        ),
                      ),
                    ),
                  ),

                  // ==================================================
                  // ORDERS PENDING
                  // ==================================================

                  _pos(
                    scale,
                    left: 22,
                    top: 487,
                    width: 346,
                    height: 91,
                    child: Container(
                      decoration: BoxDecoration(
                        color: _white,
                        borderRadius:
                            BorderRadius.circular(14 * scale),
                      ),
                    ),
                  ),

                  _pos(
                    scale,
                    left: 39,
                    top: 503,
                    width: 60,
                    height: 60,
                    child: Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: _brown,
                          width: 3 * scale,
                        ),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        '6',
                        style: _style(
                          scale,
                          family: 'Poppins',
                          size: 36,
                          weight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),

                  _pos(
                    scale,
                    left: 125,
                    top: 503,
                    width: 160,
                    height: 27,
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Orders Pending',
                        maxLines: 1,
                        style: _style(
                          scale,
                          family: 'Poppins',
                          size: 18,
                          weight: FontWeight.w400,
                        ),
                      ),
                    ),
                  ),

                  _pos(
                    scale,
                    left: 125,
                    top: 536,
                    width: 180,
                    height: 27,
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        '4 drinks, 2 pastry',
                        maxLines: 1,
                        style: _style(
                          scale,
                          family: 'Poppins',
                          size: 18,
                          weight: FontWeight.w300,
                          color: const MaterialColor(
                            0xCC000000,
                            {},
                          ),
                        ),
                      ),
                    ),
                  ),

                  // ==================================================
                  // TODAY'S TASK HEADER
                  // ==================================================

                  _pos(
                    scale,
                    left: 7,
                    top: 588,
                    width: 140,
                    height: 27,
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Today’s Task',
                        maxLines: 1,
                        style: _style(
                          scale,
                          family: 'Poppins',
                          size: 18,
                          weight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),

                  _pos(
                    scale,
                    left: 300,
                    top: 591,
                    width: 60,
                    height: 21,
                    child: InkWell(
                      onTap: () {
                        _showMessage(
                          'All tasks will be connected later.',
                        );
                      },
                      child: Align(
                        alignment: Alignment.centerRight,
                        child: Text(
                          'View All',
                          style: _style(
                            scale,
                            family: 'Poppins',
                            size: 14,
                            weight: FontWeight.w300,
                          ),
                        ),
                      ),
                    ),
                  ),

                  // ==================================================
                  // TODAY'S TASK CARD
                  // ==================================================

                  _pos(
                    scale,
                    left: 17,
                    top: 619,
                    width: 356,
                    height: 141,
                    child: Container(
                      decoration: BoxDecoration(
                        color: _white,
                        borderRadius:
                            BorderRadius.circular(8 * scale),
                      ),
                    ),
                  ),

                  // First task checkbox
                  _pos(
                    scale,
                    left: 28,
                    top: 647,
                    width: 32,
                    height: 32,
                    child: InkWell(
                      borderRadius:
                          BorderRadius.circular(12 * scale),
                      onTap: () {
                        setState(() {
                          _prepareCappuccino =
                              !_prepareCappuccino;
                        });
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: _brown,
                            width: 2 * scale,
                          ),
                          borderRadius:
                              BorderRadius.circular(
                            12 * scale,
                          ),
                        ),
                        alignment: Alignment.center,
                        child: _prepareCappuccino
                            ? Icon(
                                Icons.check,
                                size: 23 * scale,
                                color: _black,
                              )
                            : const SizedBox(),
                      ),
                    ),
                  ),

                  _pos(
                    scale,
                    left: 75,
                    top: 652,
                    width: 230,
                    height: 22,
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Prepare Cappuccino Mix',
                        maxLines: 1,
                        style: _style(
                          scale,
                          family: 'Inter',
                          size: 18,
                          weight: FontWeight.w400,
                        ),
                      ),
                    ),
                  ),

                  // Divider
                  _pos(
                    scale,
                    left: 30,
                    top: 691,
                    width: 330,
                    height: 1,
                    child: Container(
                      color: _black,
                    ),
                  ),

                  // Second task checkbox
                  _pos(
                    scale,
                    left: 28,
                    top: 704,
                    width: 32,
                    height: 32,
                    child: InkWell(
                      borderRadius:
                          BorderRadius.circular(12 * scale),
                      onTap: () {
                        setState(() {
                          _restockBeans =
                              !_restockBeans;
                        });
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: _brown,
                            width: 2 * scale,
                          ),
                          borderRadius:
                              BorderRadius.circular(
                            12 * scale,
                          ),
                        ),
                        alignment: Alignment.center,
                        child: _restockBeans
                            ? Icon(
                                Icons.check,
                                size: 23 * scale,
                                color: _black,
                              )
                            : const SizedBox(),
                      ),
                    ),
                  ),

                  _pos(
                    scale,
                    left: 75,
                    top: 709,
                    width: 230,
                    height: 22,
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Restock Coffee Beans',
                        maxLines: 1,
                        style: _style(
                          scale,
                          family: 'Inter',
                          size: 18,
                          weight: FontWeight.w400,
                        ),
                      ),
                    ),
                  ),

                  // ==================================================
                  // BOTTOM NAVIGATION
                  // ==================================================

                  _pos(
                    scale,
                    left: 0,
                    top: 784,
                    width: 390,
                    height: 60,
                    child: Container(
                      color: _white,
                    ),
                  ),

                  _navItem(
                    scale,
                    centerX: 48.75,
                    icon: Icons.dashboard_outlined,
                    label: 'Dashboard',
                    active: true,
                    onTap: () {},
                  ),

                  _navItem(
  scale,
  centerX: 146.25,
  icon: Icons.receipt_long_outlined,
  label: 'Orders',
  onTap: () {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) =>
            const StaffOrdersScreen(),
      ),
    );
  },
),

                  _navItem(
                    scale,
                    centerX: 243.75,
                    icon: Icons.inventory_2_outlined,
                    label: 'Inventory',
                    onTap: () {
  Navigator.pushReplacement(
    context,
    MaterialPageRoute(
      builder: (context) => const StaffInventoryScreen(),
    ),
  );
},
                  ),

                  _navItem(
                    scale,
                    centerX: 341.25,
                    icon: Icons.account_circle_outlined,
                    label: 'Profile',
                    onTap: () {
  Navigator.pushReplacement(
    context,
    MaterialPageRoute(
      builder: (context) =>
          const StaffProfileScreen(),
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

  Widget _navItem(
    double scale, {
    required double centerX,
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    bool active = false,
  }) {
    return _pos(
      scale,
      left: centerX - 35,
      top: 784,
      width: 70,
      height: 60,
      child: InkWell(
        onTap: onTap,
        child: Column(
          children: [
            SizedBox(height: 12 * scale),

            Container(
              width: active ? 44 * scale : 26 * scale,
              height: 26 * scale,
              decoration: active
                  ? BoxDecoration(
                      color: _activeNav,
                      borderRadius:
                          BorderRadius.circular(
                        8 * scale,
                      ),
                    )
                  : null,
              alignment: Alignment.center,
              child: Icon(
                icon,
                size: 26 * scale,
                color: _black,
              ),
            ),

            Text(
              label,
              maxLines: 1,
              style: _style(
                scale,
                family: 'Poppins',
                size: 10,
                weight: FontWeight.w300,
                letterSpacing: 0.20,
              ),
            ),
          ],
        ),
      ),
    );
  }
}