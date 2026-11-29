import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'staff_dashboard_screen.dart';
import 'staff_orders_screen.dart';
import 'staff_inventory_screen.dart';
import 'staff_profile_screen.dart';

class StaffOrderDetailsScreen extends StatefulWidget {
  const StaffOrderDetailsScreen({super.key});

  @override
  State<StaffOrderDetailsScreen> createState() =>
      _StaffOrderDetailsScreenState();
}

class _StaffOrderDetailsScreenState
    extends State<StaffOrderDetailsScreen> {
  static const MaterialColor _background =
      MaterialColor(0xFFF3E9D8, {});

  static const MaterialColor _brown =
      MaterialColor(0xFF3B2418, {});

  static const MaterialColor _lineBrown =
      MaterialColor(0x996F4E37, {});

  static const MaterialColor _statusBrown =
      MaterialColor(0xFF2B1B14, {});

  static const MaterialColor _activeStep =
      MaterialColor(0xB3A58D7A, {});

  static const MaterialColor _inactiveLine =
      MaterialColor(0x402B1B14, {});

  static const MaterialColor _readyButton =
      MaterialColor(0x993B2418, {});

  static const MaterialColor _timeBackground =
      MaterialColor(0xB3F3DCCB, {});

  static const MaterialColor _black75 =
      MaterialColor(0xBF000000, {});

  static const MaterialColor _black85 =
      MaterialColor(0xD9000000, {});

  // 0 = Preparing
  // 1 = Ready
  // 2 = Completed
  int _orderStatus = 0;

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

void _openOrders() {
  if (Navigator.canPop(context)) {
    Navigator.pop(context);
  } else {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => const StaffOrdersScreen(),
      ),
    );
  }
}
  void _openDashboard() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) =>
            const StaffDashboardScreen(),
      ),
    );
  }

void _markReady() {
  if (_orderStatus >= 1) {
    _message('Order is already Ready or Completed');
    return;
  }

  setState(() {
    _orderStatus = 1;
  });

  _message('Order marked as Ready');
}

void _markCompleted() {
  if (_orderStatus == 2) {
    _message('Order is already Completed');
    return;
  }

  setState(() {
    _orderStatus = 2;
  });

  _message('Order marked as Completed');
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
                  // =====================================
                  // HEADER
                  // =====================================
                  Positioned(
                    left: 0,
                    top: 38 * scale,
                    width: 390 * scale,
                    height: 50 * scale,
                    child: Container(
                      color: Colors.white,
                    ),
                  ),

                  Positioned(
                    left: 89 * scale,
                    top: 40 * scale,
                    width: 211 * scale,
                    height: 42 * scale,
                    child: Text(
                      'Order Details',
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      softWrap: false,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w500,
                        fontSize: 28 * scale,
                        height: 42 / 28,
                        letterSpacing: 2.24 * scale,
                        color: Colors.black,
                      ),
                    ),
                  ),

                  // Back
                  Positioned(
                    left: 343 * scale,
                    top: 44 * scale,
                    width: 38 * scale,
                    height: 38 * scale,
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: _openOrders,
                      child: Center(
                        child: Container(
                          width: 26 * scale,
                          height: 26 * scale,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: Colors.black,
                              width: 1 * scale,
                            ),
                          ),
                          child: Icon(
                            Icons.arrow_back,
                            size: 17 * scale,
                            color: Colors.black,
                          ),
                        ),
                      ),
                    ),
                  ),

                  // =====================================
                  // ORDER INFO CARD
                  // =====================================
                  Positioned(
                    left: 15 * scale,
                    top: 100 * scale,
                    width: 360 * scale,
                    height: 100 * scale,
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius:
                            BorderRadius.circular(
                          10 * scale,
                        ),
                      ),
                    ),
                  ),

                  Positioned(
                    left: 30 * scale,
                    top: 104 * scale,
                    width: 130 * scale,
                    height: 21 * scale,
                    child: Text(
                      'ORDER NUMBER',
                      maxLines: 1,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w400,
                        fontSize: 14 * scale,
                        height: 21 / 14,
                        letterSpacing: 1.12 * scale,
                        color: _black85,
                      ),
                    ),
                  ),

                  Positioned(
                    left: 30 * scale,
                    top: 125 * scale,
                    width: 130 * scale,
                    height: 26 * scale,
                    child: Text(
                      '#CF - 134',
                      maxLines: 1,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w500,
                        fontSize: 17 * scale,
                        height: 26 / 17,
                        letterSpacing: 1.36 * scale,
                        color: Colors.black,
                      ),
                    ),
                  ),

                  // Time pill
                  Positioned(
                    left: 258 * scale,
                    top: 110 * scale,
                    width: 100 * scale,
                    height: 34 * scale,
                    child: Container(
                      decoration: BoxDecoration(
                        color: _timeBackground,
                        borderRadius:
                            BorderRadius.circular(
                          18 * scale,
                        ),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        '09:42 AM',
                        maxLines: 1,
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w500,
                          fontSize: 14 * scale,
                          height: 21 / 14,
                          letterSpacing: 1.12 * scale,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ),

                  // Divider
                  Positioned(
                    left: 35 * scale,
                    top: 156 * scale,
                    width: 320 * scale,
                    height: 1 * scale,
                    child: Container(
                      color: _lineBrown,
                    ),
                  ),

                  // Customer icon
                  Positioned(
                    left: 38 * scale,
                    top: 166 * scale,
                    width: 28 * scale,
                    height: 28 * scale,
                    child: Icon(
                      Icons.person_outline,
                      size: 26 * scale,
                      color: Colors.black,
                    ),
                  ),

                  Positioned(
                    left: 88 * scale,
                    top: 159 * scale,
                    width: 100 * scale,
                    height: 15 * scale,
                    child: Text(
                      'CUSTOMER',
                      maxLines: 1,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w300,
                        fontSize: 10 * scale,
                        height: 15 / 10,
                        letterSpacing: 0.8 * scale,
                        color: Colors.black,
                      ),
                    ),
                  ),

                  Positioned(
                    left: 88 * scale,
                    top: 174 * scale,
                    width: 130 * scale,
                    height: 20 * scale,
                    child: Text(
                      'RAJIV KUMAR',
                      maxLines: 1,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w500,
                        fontSize: 13 * scale,
                        height: 20 / 13,
                        letterSpacing: 1.04 * scale,
                        color: Colors.black,
                      ),
                    ),
                  ),

                  // =====================================
                  // ORDER STATUS CARD
                  // =====================================
                  Positioned(
                    left: 15 * scale,
                    top: 212 * scale,
                    width: 360 * scale,
                    height: 80 * scale,
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius:
                            BorderRadius.circular(
                          10 * scale,
                        ),
                      ),
                    ),
                  ),

                  Positioned(
                    left: 30 * scale,
                    top: 216 * scale,
                    width: 110 * scale,
                    height: 18 * scale,
                    child: Text(
                      'ORDER STATUS',
                      maxLines: 1,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w400,
                        fontSize: 12 * scale,
                        height: 18 / 12,
                        letterSpacing: 0.96 * scale,
                        color: _black85,
                      ),
                    ),
                  ),

                  // Status connector lines
                  _statusLine(
                    scale: scale,
                    left: 23,
                    width: 20,
                  ),

                  _statusLine(
                    scale: scale,
                    left: 75,
                    width: 104,
                  ),

                  _statusLine(
                    scale: scale,
                    left: 211,
                    width: 104,
                  ),

                  // Preparing
                  _statusStep(
                    scale: scale,
                    left: 42,
                    top: 243,
                    statusIndex: 0,
                    icon: Icons.soup_kitchen_outlined,
                  ),

                  // Ready
                  _statusStep(
                    scale: scale,
                    left: 178,
                    top: 243,
                    statusIndex: 1,
                    icon:
                        Icons.notifications_active_outlined,
                  ),

                  // Completed
                  _statusStep(
                    scale: scale,
                    left: 314,
                    top: 243,
                    statusIndex: 2,
                    icon: Icons.check,
                  ),

                  Positioned(
                    left: 31 * scale,
                    top: 274 * scale,
                    width: 55 * scale,
                    height: 15 * scale,
                    child: _statusLabel(
                      scale,
                      'Preparing',
                    ),
                  ),

                  Positioned(
                    left: 178 * scale,
                    top: 274 * scale,
                    width: 34 * scale,
                    height: 15 * scale,
                    child: _statusLabel(
                      scale,
                      'Ready',
                    ),
                  ),

                  Positioned(
                    left: 296 * scale,
                    top: 274 * scale,
                    width: 69 * scale,
                    height: 15 * scale,
                    child: _statusLabel(
                      scale,
                      'Completed',
                    ),
                  ),

                  // =====================================
                  // ITEMS CARD
                  // =====================================
                  Positioned(
                    left: 15 * scale,
                    top: 306 * scale,
                    width: 360 * scale,
                    height: 170 * scale,
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius:
                            BorderRadius.circular(
                          10 * scale,
                        ),
                      ),
                    ),
                  ),

                  // Velvet Espresso image
                  Positioned(
                    left: 26 * scale,
                    top: 319 * scale,
                    width: 66 * scale,
                    height: 66 * scale,
                    child: ClipRRect(
                      borderRadius:
                          BorderRadius.circular(
                        12 * scale,
                      ),
                      child: Image.asset(
                        'lib/assets/images/velvet_espresso.png',
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),

                  Positioned(
                    left: 104 * scale,
                    top: 319 * scale,
                    width: 160 * scale,
                    height: 21 * scale,
                    child: Text(
                      'Velvet espresso',
                      maxLines: 1,
                      style: TextStyle(
                        fontFamily:
                            'Cormorant Garamond',
                        fontWeight: FontWeight.w700,
                        fontSize: 17 * scale,
                        height: 21 / 17,
                        letterSpacing: 1.36 * scale,
                        color: Colors.black,
                      ),
                    ),
                  ),

                  Positioned(
                    left: 104 * scale,
                    top: 348 * scale,
                    width: 80 * scale,
                    height: 20 * scale,
                    child: Text(
                      'Qty: 1',
                      maxLines: 1,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w400,
                        fontSize: 13 * scale,
                        height: 20 / 13,
                        letterSpacing: 1.04 * scale,
                        color: _black75,
                      ),
                    ),
                  ),

                  Positioned(
                    left: 300 * scale,
                    top: 340 * scale,
                    width: 60 * scale,
                    height: 27 * scale,
                    child: Text(
                      '₹279',
                      textAlign: TextAlign.right,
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

                  // Item divider
                  Positioned(
                    left: 35 * scale,
                    top: 391 * scale,
                    width: 320 * scale,
                    height: 1 * scale,
                    child: Container(
                      color: _lineBrown,
                    ),
                  ),

                  // Iced Matcha image
                  Positioned(
                    left: 26 * scale,
                    top: 398 * scale,
                    width: 66 * scale,
                    height: 66 * scale,
                    child: ClipRRect(
                      borderRadius:
                          BorderRadius.circular(
                        12 * scale,
                      ),
                      child: Image.asset(
                        'lib/assets/images/iced_matcha.png',
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),

                  Positioned(
                    left: 104 * scale,
                    top: 406 * scale,
                    width: 150 * scale,
                    height: 21 * scale,
                    child: Text(
                      'Iced Matcha',
                      maxLines: 1,
                      style: TextStyle(
                        fontFamily:
                            'Cormorant Garamond',
                        fontWeight: FontWeight.w700,
                        fontSize: 17 * scale,
                        height: 21 / 17,
                        letterSpacing: 1.36 * scale,
                        color: Colors.black,
                      ),
                    ),
                  ),

                  Positioned(
                    left: 104 * scale,
                    top: 435 * scale,
                    width: 80 * scale,
                    height: 20 * scale,
                    child: Text(
                      'Qty: 1',
                      maxLines: 1,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w400,
                        fontSize: 13 * scale,
                        height: 20 / 13,
                        letterSpacing: 1.04 * scale,
                        color: _black75,
                      ),
                    ),
                  ),

                  Positioned(
                    left: 300 * scale,
                    top: 417 * scale,
                    width: 60 * scale,
                    height: 27 * scale,
                    child: Text(
                      '₹349',
                      textAlign: TextAlign.right,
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

                  // =====================================
                  // TOTAL CARD
                  // =====================================
                  Positioned(
                    left: 15 * scale,
                    top: 490 * scale,
                    width: 360 * scale,
                    height: 148 * scale,
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius:
                            BorderRadius.circular(
                          10 * scale,
                        ),
                      ),
                    ),
                  ),

                  _totalLabel(
                    scale: scale,
                    top: 505,
                    text: 'Subtotal',
                    size: 22,
                    weight: FontWeight.w300,
                  ),

                  _totalValue(
                    scale: scale,
                    top: 508,
                    text: '₹628',
                    weight: FontWeight.w400,
                  ),

                  _totalLabel(
                    scale: scale,
                    top: 551,
                    text: 'ST. Delivery',
                    size: 22,
                    weight: FontWeight.w300,
                  ),

                  _totalValue(
                    scale: scale,
                    top: 554,
                    text: '₹60',
                    weight: FontWeight.w400,
                  ),

                  Positioned(
                    left: 35 * scale,
                    top: 592 * scale,
                    width: 320 * scale,
                    height: 1 * scale,
                    child: Container(
                      color: _lineBrown,
                    ),
                  ),

                  _totalLabel(
                    scale: scale,
                    top: 599,
                    text: 'Total',
                    size: 24,
                    weight: FontWeight.w600,
                  ),

                  _totalValue(
                    scale: scale,
                    top: 603,
                    text: '₹688',
                    weight: FontWeight.w600,
                  ),

                  // =====================================
                  // MARK AS READY
                  // =====================================
                  Positioned(
                    left: 15 * scale,
                    top: 658 * scale,
                    width: 360 * scale,
                    height: 48 * scale,
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: _markReady,
                      child: Container(
                        decoration: BoxDecoration(
                          color: _readyButton,
                          borderRadius:
                              BorderRadius.circular(
                            18 * scale,
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment:
                              MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.coffee,
                              size: 30 * scale,
                              color: Colors.black,
                            ),
                            SizedBox(
                              width: 8 * scale,
                            ),
                            Text(
                              'Mark as Ready',
                              maxLines: 1,
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontWeight:
                                    FontWeight.w500,
                                fontSize: 24 * scale,
                                height: 36 / 24,
                                letterSpacing:
                                    0.48 * scale,
                                color: Colors.black,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  // =====================================
                  // MARK AS COMPLETED
                  // =====================================
                  Positioned(
                    left: 15 * scale,
                    top: 716 * scale,
                    width: 360 * scale,
                    height: 48 * scale,
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: _markCompleted,
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.transparent,
                          border: Border.all(
                            color: _brown,
                            width: 2 * scale,
                          ),
                          borderRadius:
                              BorderRadius.circular(
                            18 * scale,
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment:
                              MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.check_circle_outline,
                              size: 26 * scale,
                              color: Colors.black,
                            ),
                            SizedBox(
                              width: 8 * scale,
                            ),
                            Text(
                              'Mark as Completed',
                              maxLines: 1,
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontWeight:
                                    FontWeight.w500,
                                fontSize: 20 * scale,
                                height: 30 / 20,
                                letterSpacing:
                                    0.4 * scale,
                                color: Colors.black,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  // =====================================
                  // BOTTOM NAV BACKGROUND
                  // =====================================
                  Positioned(
                    left: 0,
                    top: 784 * scale,
                    width: 390 * scale,
                    height: 60 * scale,
                    child: Container(
                      color: Colors.white,
                    ),
                  ),

                  // Orders active highlight
                  Positioned(
                    left: 124.25 * scale,
                    top: 796 * scale,
                    width: 44 * scale,
                    height: 26 * scale,
                    child: Container(
                      decoration: BoxDecoration(
                        color: const MaterialColor(
                          0xFFD0AE9B,
                          {},
                        ),
                        borderRadius:
                            BorderRadius.circular(
                          8 * scale,
                        ),
                      ),
                    ),
                  ),

                  _bottomNavItem(
                    scale: scale,
                    centerX: 53,
                    icon: Icons.dashboard_outlined,
                    label: 'Dashboard',
                    onTap: _openDashboard,
                  ),

                  _bottomNavItem(
                    scale: scale,
                    centerX: 150,
                    icon: Icons.receipt_long_outlined,
                    label: 'Orders',
                    onTap: _openOrders,
                  ),

                  _bottomNavItem(
                    scale: scale,
                    centerX: 251,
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

                  _bottomNavItem(
                    scale: scale,
                    centerX: 355,
                    icon: Icons.account_circle_outlined,
                    label: 'Profile',
                    onTap: () {
  Navigator.pushReplacement(
    context,
    MaterialPageRoute(
      builder: (context) => const StaffProfileScreen(),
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

  // =====================================
  // STATUS LINE
  // =====================================
  Widget _statusLine({
    required double scale,
    required double left,
    required double width,
  }) {
    return Positioned(
      left: left * scale,
      top: 260 * scale,
      width: width * scale,
      height: 3 * scale,
      child: Container(
        color: _inactiveLine,
      ),
    );
  }

  // =====================================
  // STATUS STEP
  // =====================================
  Widget _statusStep({
    required double scale,
    required double left,
    required double top,
    required int statusIndex,
    required IconData icon,
  }) {
    final bool reached =
        _orderStatus >= statusIndex;

    return Positioned(
      left: left * scale,
      top: top * scale,
      width: 34 * scale,
      height: 34 * scale,
      child: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: reached
    ? _activeStep
    : Colors.white,
          border: Border.all(
            color: _statusBrown,
            width: 1.5 * scale,
          ),
        ),
        alignment: Alignment.center,
        child: Icon(
          icon,
          size: 23 * scale,
          color: Colors.black,
        ),
      ),
    );
  }

  // =====================================
  // STATUS LABEL
  // =====================================
  Widget _statusLabel(
    double scale,
    String text,
  ) {
    return Text(
      text,
      textAlign: TextAlign.center,
      maxLines: 1,
      style: TextStyle(
        fontFamily: 'Cormorant Garamond',
        fontWeight: FontWeight.w600,
        fontSize: 12 * scale,
        height: 15 / 12,
        letterSpacing: 0.96 * scale,
        color: Colors.black,
      ),
    );
  }

  // =====================================
  // TOTAL LABEL
  // =====================================
  Widget _totalLabel({
    required double scale,
    required double top,
    required String text,
    required double size,
    required FontWeight weight,
  }) {
    return Positioned(
      left: 22 * scale,
      top: top * scale,
      width: 170 * scale,
      height: 36 * scale,
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          text,
          maxLines: 1,
          style: TextStyle(
            fontFamily: 'Poppins',
            fontWeight: weight,
            fontSize: size * scale,
            height: 1.5,
            letterSpacing: 0.44 * scale,
            color: Colors.black,
          ),
        ),
      ),
    );
  }

  // =====================================
  // TOTAL VALUE
  // =====================================
  Widget _totalValue({
    required double scale,
    required double top,
    required String text,
    required FontWeight weight,
  }) {
    return Positioned(
      left: 285 * scale,
      top: top * scale,
      width: 70 * scale,
      height: 27 * scale,
      child: Text(
        text,
        textAlign: TextAlign.right,
        maxLines: 1,
        style: TextStyle(
          fontFamily: 'Poppins',
          fontWeight: weight,
          fontSize: 18 * scale,
          height: 27 / 18,
          letterSpacing: 0.36 * scale,
          color: Colors.black,
        ),
      ),
    );
  }

  // =====================================
  // BOTTOM NAV ITEM
  // =====================================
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
            SizedBox(
              height: 8 * scale,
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