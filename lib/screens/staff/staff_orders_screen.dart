import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'staff_dashboard_screen.dart';
import 'staff_order_details_screen.dart';
import 'staff_inventory_screen.dart';
import 'staff_profile_screen.dart';

class StaffOrdersScreen extends StatefulWidget {
  const StaffOrdersScreen({super.key});

  @override
  State<StaffOrdersScreen> createState() =>
      _StaffOrdersScreenState();
}

class _StaffOrdersScreenState extends State<StaffOrdersScreen> {
  final TextEditingController _searchController =
      TextEditingController();

  String _selectedFilter = 'All';

  static const MaterialColor _background =
      MaterialColor(0xFFF3E9D8, {});

  static const MaterialColor _brown =
      MaterialColor(0xFF452B19, {});

  static const MaterialColor _darkBrown =
      MaterialColor(0xFF3B2418, {});

  static const MaterialColor _borderBrown =
      MaterialColor(0xFFA58D7A, {});

  static const MaterialColor _searchBorder =
      MaterialColor(0xFFD5C6B5, {});

  static const MaterialColor _preparingBackground =
      MaterialColor(0xB3F3DCCB, {});

  static const MaterialColor _completedBackground =
      MaterialColor(0x3334C759, {});

  static const MaterialColor _green =
      MaterialColor(0xFF34C759, {});

  static const MaterialColor _lineBrown =
      MaterialColor(0x996F4E37, {});

  static const MaterialColor _black60 =
      MaterialColor(0x99000000, {});

  static const MaterialColor _black85 =
      MaterialColor(0xD9000000, {});

  @override
  void initState() {
    super.initState();

    SystemChrome.setEnabledSystemUIMode(
      SystemUiMode.immersiveSticky,
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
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
            const StaffDashboardScreen(),
      ),
    );
  }

  bool _showOrder({
    required String status,
    required String customer,
    required String orderNumber,
  }) {
    if (_selectedFilter != 'All' &&
        _selectedFilter != status) {
      return false;
    }

    final String query =
        _searchController.text.trim().toLowerCase();

    if (query.isEmpty) {
      return true;
    }

    return customer.toLowerCase().contains(query) ||
        orderNumber.toLowerCase().contains(query) ||
        status.toLowerCase().contains(query);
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

              final bool showOrder134 = _showOrder(
                status: 'Preparing',
                customer: 'Rajiv Kumar',
                orderNumber: '134',
              );

              final bool showOrder132 = _showOrder(
                status: 'Completed',
                customer: 'Karan Patel',
                orderNumber: '132',
              );

              return Stack(
                children: [
                  // =====================================
                  // HEADER
                  // =====================================
                  Positioned(
                    left: 0,
                    top: 43 * scale,
                    width: 390 * scale,
                    height: 50 * scale,
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(
                          color: _borderBrown,
                          width: 0.7 * scale,
                        ),
                      ),
                    ),
                  ),

                  // =====================================
                  // CAFFIORA
                  // =====================================
                  Positioned(
                    left: 6 * scale,
                    top: 46 * scale,
                    width: 240 * scale,
                    height: 47 * scale,
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'CAFFIORA',
                        maxLines: 1,
                        softWrap: false,
                        style: TextStyle(
                          fontFamily:
                              'Cormorant Garamond',
                          fontWeight: FontWeight.w600,
                          fontSize: 34 * scale,
                          height: 41 / 34,
                          letterSpacing: 2.72 * scale,
                          color: _darkBrown,
                        ),
                      ),
                    ),
                  ),

                  // =====================================
                  // NOTIFICATION CIRCLE
                  // =====================================
                  Positioned(
                    left: 345 * scale,
                    top: 53 * scale,
                    width: 30 * scale,
                    height: 30 * scale,
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () {
                        _message(
                          'Notifications will be connected later.',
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
                        child: Icon(
                          Icons.notifications_none_rounded,
                          size: 24 * scale,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ),

                  // =====================================
                  // SEARCH
                  // =====================================
                  Positioned(
                    left: 15 * scale,
                    top: 113 * scale,
                    width: 360 * scale,
                    height: 41 * scale,
                    child: TextField(
                      controller: _searchController,
                      onChanged: (_) {
                        setState(() {});
                      },
                      textInputAction:
                          TextInputAction.search,
                      style: TextStyle(
                        fontFamily:
                            'Cormorant Garamond',
                        fontWeight: FontWeight.w500,
                        fontSize: 18 * scale,
                        letterSpacing: 1.6 * scale,
                        color: Colors.black,
                      ),
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.white,
                        hintText:
                            'Search orders or customers...',
                        hintStyle: TextStyle(
                          fontFamily:
                              'Cormorant Garamond',
                          fontWeight: FontWeight.w500,
                          fontSize: 20 * scale,
                          height: 24 / 20,
                          letterSpacing: 1.6 * scale,
                          color: _black60,
                        ),
                        prefixIcon: Icon(
                          Icons.search,
                          size: 26 * scale,
                          color: Colors.black,
                        ),
                        suffixIcon:
                            _searchController.text.isEmpty
                                ? null
                                : GestureDetector(
                                    onTap: () {
                                      _searchController
                                          .clear();
                                      setState(() {});
                                    },
                                    child: Icon(
                                      Icons.close,
                                      size: 20 * scale,
                                      color: Colors.black,
                                    ),
                                  ),
                        contentPadding:
                            EdgeInsets.symmetric(
                          vertical: 7 * scale,
                        ),
                        enabledBorder:
                            OutlineInputBorder(
                          borderRadius:
                              BorderRadius.circular(
                            8 * scale,
                          ),
                          borderSide: BorderSide(
                            color: _searchBorder,
                            width: 1 * scale,
                          ),
                        ),
                        focusedBorder:
                            OutlineInputBorder(
                          borderRadius:
                              BorderRadius.circular(
                            8 * scale,
                          ),
                          borderSide: BorderSide(
                            color: _brown,
                            width: 1 * scale,
                          ),
                        ),
                      ),
                    ),
                  ),

                  // =====================================
                  // FILTERS
                  // =====================================
                  _filterChip(
                    scale: scale,
                    label: 'All',
                    left: 12,
                    width: 60,
                  ),

                  _filterChip(
                    scale: scale,
                    label: 'Preparing',
                    left: 87,
                    width: 100,
                  ),

                  _filterChip(
                    scale: scale,
                    label: 'Ready',
                    left: 202,
                    width: 60,
                  ),

                  _filterChip(
                    scale: scale,
                    label: 'Completed',
                    left: 277,
                    width: 100,
                  ),

                  // =====================================
                  // ORDER #134
                  // =====================================
                  if (showOrder134)
                    _order134(scale),

                  // =====================================
                  // ORDER #132
                  // =====================================
                  if (showOrder132)
  _order132(
    scale,
    moveUp: !showOrder134,
  ),

                  // =====================================
                  // EMPTY FILTER / SEARCH RESULT
                  // =====================================
                  if (!showOrder134 && !showOrder132)
                    Positioned(
                      left: 20 * scale,
                      top: 300 * scale,
                      width: 350 * scale,
                      height: 100 * scale,
                      child: Center(
                        child: Text(
                          'No orders found',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontWeight:
                                FontWeight.w400,
                            fontSize: 17 * scale,
                            color: _black60,
                          ),
                        ),
                      ),
                    ),

                  // =====================================
                  // BOTTOM NAVIGATION BACKGROUND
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

                  // Orders active background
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

                  // =====================================
                  // DASHBOARD
                  // =====================================
                  _bottomNavItem(
                    scale: scale,
                    centerX: 53,
                    icon: Icons.dashboard_outlined,
                    label: 'Dashboard',
                    onTap: _openDashboard,
                  ),

                  // =====================================
                  // ORDERS
                  // =====================================
                  _bottomNavItem(
                    scale: scale,
                    centerX: 150,
                    icon: Icons.receipt_long_outlined,
                    label: 'Orders',
                    onTap: () {},
                  ),

                  // =====================================
                  // INVENTORY
                  // =====================================
                  _bottomNavItem(
                    scale: scale,
                    centerX: 251,
                    icon: Icons.inventory_2_outlined,
                    label: 'Inventory',
                    onTap: () {
  Navigator.pushReplacement(
    context,
    MaterialPageRoute(
      builder: (context) =>
          const StaffInventoryScreen(),
    ),
  );
},
                  ),

                  // =====================================
                  // PROFILE
                  // =====================================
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
  // FILTER CHIP
  // =====================================
  Widget _filterChip({
    required double scale,
    required String label,
    required double left,
    required double width,
  }) {
    final bool selected =
        _selectedFilter == label;

    return Positioned(
      left: left * scale,
      top: 166 * scale,
      width: width * scale,
      height: 34 * scale,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () {
          setState(() {
            _selectedFilter = label;
          });
        },
        child: Container(
          decoration: BoxDecoration(
            color: selected
                ? _brown
                : Colors.white,
            borderRadius:
                BorderRadius.circular(
              18 * scale,
            ),
          ),
          child: Center(
            child: Text(
              label,
              maxLines: 1,
              softWrap: false,
              style: TextStyle(
                fontFamily:
                    'Cormorant Garamond',
                fontWeight: FontWeight.w600,
                fontSize: 16 * scale,
                height: 19 / 16,
                letterSpacing: 1.28 * scale,
                color: selected
                    ? Colors.white
                    : Colors.black,
              ),
            ),
          ),
        ),
      ),
    );
  }

  // =====================================
  // ORDER 134
  // =====================================
  Widget _order134(double scale) {
    return Positioned(
      left: 9 * scale,
      top: 228 * scale,
      width: 372 * scale,
      height: 245 * scale,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius:
              BorderRadius.circular(
            10 * scale,
          ),
        ),
        child: Stack(
          children: [
            // Order number
            Positioned(
              left: 16 * scale,
              top: 0,
              width: 130 * scale,
              height: 24 * scale,
              child: Text(
                'ORDER #134',
                maxLines: 1,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w300,
                  fontSize: 16 * scale,
                  height: 24 / 16,
                  letterSpacing: 1.28 * scale,
                  color: _black85,
                ),
              ),
            ),

            // Preparing pill
            Positioned(
              left: 246 * scale,
              top: 14 * scale,
              width: 100 * scale,
              height: 34 * scale,
              child: Container(
                decoration: BoxDecoration(
                  color: _preparingBackground,
                  borderRadius:
                      BorderRadius.circular(
                    18 * scale,
                  ),
                ),
                child: Row(
                  mainAxisAlignment:
                      MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 12 * scale,
                      height: 12 * scale,
                      decoration:
                          const BoxDecoration(
                        color: _brown,
                        shape: BoxShape.circle,
                      ),
                    ),
                    SizedBox(
                      width: 4 * scale,
                    ),
                    Text(
                      'Preparing',
                      style: TextStyle(
                        fontFamily:
                            'Cormorant Garamond',
                        fontWeight:
                            FontWeight.w600,
                        fontSize: 16 * scale,
                        height: 19 / 16,
                        letterSpacing:
                            1.28 * scale,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Customer
            Positioned(
              left: 16 * scale,
              top: 37 * scale,
              width: 180 * scale,
              height: 27 * scale,
              child: Text(
                'RAJIV KUMAR',
                maxLines: 1,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w400,
                  fontSize: 18 * scale,
                  height: 27 / 18,
                  letterSpacing: 1.44 * scale,
                  color: Colors.black,
                ),
              ),
            ),

            // Divider 1
            Positioned(
              left: 16 * scale,
              top: 74 * scale,
              width: 320 * scale,
              height: 1 * scale,
              child: Container(
                color: _lineBrown,
              ),
            ),

            // Items heading
            Positioned(
              left: 16 * scale,
              top: 90 * scale,
              width: 80 * scale,
              height: 22 * scale,
              child: Text(
                'Items',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w300,
                  fontSize: 14 * scale,
                  height: 21 / 14,
                  letterSpacing: 1.12 * scale,
                  color: _black85,
                ),
              ),
            ),

            // Time heading
            Positioned(
              left: 276 * scale,
              top: 99 * scale,
              width: 60 * scale,
              height: 22 * scale,
              child: Text(
                'Time',
                textAlign: TextAlign.right,
                style: TextStyle(
                  fontFamily:
                      'Cormorant Garamond',
                  fontWeight: FontWeight.w600,
                  fontSize: 18 * scale,
                  height: 22 / 18,
                  letterSpacing: 1.44 * scale,
                  color: _black60,
                ),
              ),
            ),

            // Items
            Positioned(
              left: 16 * scale,
              top: 126 * scale,
              width: 175 * scale,
              height: 46 * scale,
              child: Text(
                '2 Items (Espresso,\nIces...)',
                maxLines: 2,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w400,
                  fontSize: 15 * scale,
                  height: 22 / 15,
                  letterSpacing: 1.2 * scale,
                  color: Colors.black,
                ),
              ),
            ),

            // Time
            Positioned(
              left: 240 * scale,
              top: 155 * scale,
              width: 105 * scale,
              height: 24 * scale,
              child: Text(
                '4 min ago',
                textAlign: TextAlign.right,
                maxLines: 1,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w300,
                  fontSize: 16 * scale,
                  height: 24 / 16,
                  letterSpacing: 1.28 * scale,
                  color: Colors.black,
                ),
              ),
            ),

            // Divider 2
            Positioned(
              left: 16 * scale,
              top: 187 * scale,
              width: 320 * scale,
              height: 1 * scale,
              child: Container(
                color: _lineBrown,
              ),
            ),

            // Price
            Positioned(
              left: 16 * scale,
              top: 204 * scale,
              width: 65 * scale,
              height: 27 * scale,
              child: Text(
                '₹688',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w400,
                  fontSize: 18 * scale,
                  height: 27 / 18,
                  letterSpacing: 0.36 * scale,
                  color: _brown,
                ),
              ),
            ),

            // View Details
            Positioned(
              left: 94 * scale,
              top: 204 * scale,
              width: 110 * scale,
              height: 28 * scale,
              child: GestureDetector(
                behavior:
                    HitTestBehavior.opaque,
               onTap: () {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) =>
          const StaffOrderDetailsScreen(),
    ),
  );
},
                child: Container(
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: _brown,
                      width: 1 * scale,
                    ),
                    borderRadius:
                        BorderRadius.circular(
                      8 * scale,
                    ),
                  ),
                  child: Center(
                    child: Text(
                      'View Details',
                      maxLines: 1,
                      style: TextStyle(
                        fontFamily: 'Ponomar',
                        fontWeight:
                            FontWeight.w400,
                        fontSize: 16 * scale,
                        height: 26 / 16,
                        letterSpacing:
                            0.32 * scale,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ),
              ),
            ),

            // Update Status
            Positioned(
              left: 224 * scale,
              top: 203 * scale,
              width: 110 * scale,
              height: 28 * scale,
              child: GestureDetector(
                behavior:
                    HitTestBehavior.opaque,
                onTap: () {
                  _message(
                    'Order status update will be connected later.',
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
                  child: Center(
                    child: Text(
                      'Update Status',
                      maxLines: 1,
                      style: TextStyle(
                        fontFamily: 'Ponomar',
                        fontWeight:
                            FontWeight.w400,
                        fontSize: 16 * scale,
                        height: 26 / 16,
                        letterSpacing:
                            0.32 * scale,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // =====================================
  // ORDER 132
  // =====================================
  Widget _order132(double scale, {bool moveUp = false}) {
    return Positioned(
      left: 9 * scale,
      top: (moveUp ? 228 : 511) * scale,
      width: 372 * scale,
      height: 245 * scale,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius:
              BorderRadius.circular(
            10 * scale,
          ),
        ),
        child: Stack(
          children: [
            // Order number
            Positioned(
              left: 16 * scale,
              top: 10 * scale,
              width: 130 * scale,
              height: 24 * scale,
              child: Text(
                'ORDER #132',
                maxLines: 1,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w300,
                  fontSize: 16 * scale,
                  height: 24 / 16,
                  letterSpacing: 1.28 * scale,
                  color: _black85,
                ),
              ),
            ),

            // Completed pill
            Positioned(
              left: 256 * scale,
              top: 43 * scale,
              width: 100 * scale,
              height: 34 * scale,
              child: Container(
                decoration: BoxDecoration(
                  color: _completedBackground,
                  borderRadius:
                      BorderRadius.circular(
                    18 * scale,
                  ),
                ),
                child: Center(
                  child: Text(
                    'Completed',
                    maxLines: 1,
                    style: TextStyle(
                      fontFamily:
                          'Cormorant Garamond',
                      fontWeight:
                          FontWeight.w600,
                      fontSize: 16 * scale,
                      height: 19 / 16,
                      letterSpacing:
                          1.28 * scale,
                      color: _green,
                    ),
                  ),
                ),
              ),
            ),

            // Customer
            Positioned(
              left: 16 * scale,
              top: 49 * scale,
              width: 180 * scale,
              height: 27 * scale,
              child: Text(
                'KARAN PATEL',
                maxLines: 1,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w400,
                  fontSize: 18 * scale,
                  height: 27 / 18,
                  letterSpacing: 1.44 * scale,
                  color: Colors.black,
                ),
              ),
            ),

            // Divider 1
            Positioned(
              left: 16 * scale,
              top: 97 * scale,
              width: 320 * scale,
              height: 1 * scale,
              child: Container(
                color: _lineBrown,
              ),
            ),

            // Items heading
            Positioned(
              left: 16 * scale,
              top: 101 * scale,
              width: 80 * scale,
              height: 24 * scale,
              child: Text(
                'Items',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w300,
                  fontSize: 16 * scale,
                  height: 24 / 16,
                  letterSpacing: 1.28 * scale,
                  color: _black85,
                ),
              ),
            ),

            // Time heading
            Positioned(
              left: 280 * scale,
              top: 113 * scale,
              width: 76 * scale,
              height: 22 * scale,
              child: Text(
                'Time',
                textAlign: TextAlign.right,
                style: TextStyle(
                  fontFamily:
                      'Cormorant Garamond',
                  fontWeight: FontWeight.w600,
                  fontSize: 18 * scale,
                  height: 22 / 18,
                  letterSpacing: 1.44 * scale,
                  color: _black60,
                ),
              ),
            ),

            // Items
            Positioned(
              left: 16 * scale,
              top: 131 * scale,
              width: 165 * scale,
              height: 69 * scale,
              child: Text(
                '4 Item (Italian.. ,\nCroissant...)',
                maxLines: 2,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w400,
                  fontSize: 15 * scale,
                  height: 22 / 15,
                  letterSpacing: 1.2 * scale,
                  color: Colors.black,
                ),
              ),
            ),

            // Time
            Positioned(
              left: 240 * scale,
              top: 154 * scale,
              width: 118 * scale,
              height: 24 * scale,
              child: Text(
                '26 min ago',
                textAlign: TextAlign.right,
                maxLines: 1,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w300,
                  fontSize: 16 * scale,
                  height: 24 / 16,
                  letterSpacing: 1.28 * scale,
                  color: Colors.black,
                ),
              ),
            ),

            // Divider 2
            Positioned(
              left: 16 * scale,
              top: 191 * scale,
              width: 320 * scale,
              height: 1 * scale,
              child: Container(
                color: _lineBrown,
              ),
            ),

            // Price
            Positioned(
              left: 17 * scale,
              top: 207 * scale,
              width: 70 * scale,
              height: 27 * scale,
              child: Text(
                '₹1279',
                maxLines: 1,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w400,
                  fontSize: 18 * scale,
                  height: 27 / 18,
                  letterSpacing: 0.36 * scale,
                  color: _brown,
                ),
              ),
            ),

            // View Order History
            Positioned(
              left: 169 * scale,
              top: 213 * scale,
              width: 152 * scale,
              height: 28 * scale,
              child: GestureDetector(
                behavior:
                    HitTestBehavior.opaque,
                onTap: () {
                  _message(
                    'Order history will be connected later.',
                  );
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: const MaterialColor(
                      0xFFF1E7DF,
                      {},
                    ),
                    border: Border.all(
                      color: _brown,
                      width: 1 * scale,
                    ),
                    borderRadius:
                        BorderRadius.circular(
                      8 * scale,
                    ),
                  ),
                  child: Center(
                    child: Text(
                      'View Order History',
                      maxLines: 1,
                      style: TextStyle(
                        fontFamily: 'Ponomar',
                        fontWeight:
                            FontWeight.w400,
                        fontSize: 16 * scale,
                        height: 26 / 16,
                        letterSpacing:
                            0.32 * scale,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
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