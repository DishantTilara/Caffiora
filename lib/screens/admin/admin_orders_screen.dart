import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'admin_dashboard_screen.dart';
import 'admin_management_screen.dart';
import 'admin_reports_screen.dart';
import 'admin_profile_screen.dart';

class AdminOrdersScreen extends StatefulWidget {
  const AdminOrdersScreen({super.key});

  @override
  State<AdminOrdersScreen> createState() =>
      _AdminOrdersScreenState();
}

class _AdminOrdersScreenState
    extends State<AdminOrdersScreen> {
  static const MaterialColor _background =
      MaterialColor(0xFFF3E9D8, {});

  static const MaterialColor _brown =
      MaterialColor(0xFF452B19, {});

  static const MaterialColor _logoBrown =
      MaterialColor(0xFF3B2418, {});

  static const MaterialColor _headerBorder =
      MaterialColor(0xFFA58D7A, {});

  static const MaterialColor _searchBorder =
      MaterialColor(0xFFD5C6B5, {});

  static const MaterialColor _divider =
      MaterialColor(0x996F4E37, {});

  static const MaterialColor _preparingBg =
      MaterialColor(0xB3F3DCCB, {});

  static const MaterialColor _readyGreen =
      MaterialColor(0xFF34C759, {});

  static const MaterialColor _readyBg =
      MaterialColor(0x2634C759, {});

  static const MaterialColor _completedBg =
      MaterialColor(0x807B6758, {});

  static const MaterialColor _activeNav =
      MaterialColor(0xFFD0AE9B, {});

  final TextEditingController _searchController =
      TextEditingController();

  String _selectedFilter = 'All';

  final List<Map<String, String>> _orders = [
    {
      'number': '#134',
      'name': 'RAJIV KUMAR',
      'status': 'Preparing',
      'items': '2 Items (Espresso,\nIces...)',
      'time': '4 min ago',
      'price': '₹688',
    },
    {
      'number': '#133',
      'name': 'PRIYA SHAH',
      'status': 'Ready',
      'items': '3 Items (Velvet..,\nIces...)',
      'time': '14 min ago',
      'price': '₹939',
    },
    {
      'number': '#132',
      'name': 'KARAN PATEL',
      'status': 'Completed',
      'items': '4 Item (Italian..,\nCroissant...)',
      'time': '26 min ago',
      'price': '₹1279',
    },
  ];

  @override
  void initState() {
    super.initState();

    SystemChrome.setEnabledSystemUIMode(
      SystemUiMode.immersiveSticky,
    );

    _searchController.addListener(() {
      setState(() {});
    });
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

  List<Map<String, String>> get _visibleOrders {
    final String search =
        _searchController.text
            .trim()
            .toLowerCase();

    return _orders.where((order) {
      final bool filterMatches =
          _selectedFilter == 'All' ||
          order['status'] == _selectedFilter;

      final bool searchMatches =
          search.isEmpty ||
          order['name']!
              .toLowerCase()
              .contains(search) ||
          order['number']!
              .toLowerCase()
              .contains(search) ||
          order['status']!
              .toLowerCase()
              .contains(search);

      return filterMatches && searchMatches;
    }).toList();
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

              final orders = _visibleOrders;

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
                          color: _headerBorder,
                          width: 0.7 * scale,
                        ),
                      ),
                    ),
                  ),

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

                  // =====================================
                  // SEARCH
                  // =====================================
                  Positioned(
                    left: 24 * scale,
                    top: 104 * scale,
                    width: 343 * scale,
                    height: 41 * scale,
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(
                          color: _searchBorder,
                          width: 1 * scale,
                        ),
                        borderRadius:
                            BorderRadius.circular(
                          8 * scale,
                        ),
                      ),
                      child: Row(
                        children: [
                          SizedBox(
                            width: 7 * scale,
                          ),
                          Icon(
                            Icons.search,
                            size: 26 * scale,
                            color: Colors.black,
                          ),
                          SizedBox(
                            width: 12 * scale,
                          ),
                          Expanded(
                            child: TextField(
                              controller:
                                  _searchController,
                              maxLines: 1,
                              decoration:
                                  InputDecoration(
                                isDense: true,
                                border:
                                    InputBorder.none,
                                hintText:
                                    'Search orders...',
                                hintStyle:
                                    TextStyle(
                                  fontFamily:
                                      'Cormorant Garamond',
                                  fontWeight:
                                      FontWeight.w500,
                                  fontSize:
                                      22 * scale,
                                  letterSpacing:
                                      1.76 *
                                          scale,
                                  color:
                                      const MaterialColor(
                                    0x99000000,
                                    {},
                                  ),
                                ),
                              ),
                              style: TextStyle(
                                fontFamily:
                                    'Cormorant Garamond',
                                fontWeight:
                                    FontWeight.w500,
                                fontSize:
                                    20 * scale,
                                letterSpacing:
                                    1.2 * scale,
                                color:
                                    Colors.black,
                              ),
                            ),
                          ),
                          if (_searchController
                              .text
                              .isNotEmpty)
                            GestureDetector(
                              onTap: () {
                                _searchController
                                    .clear();
                              },
                              child: Padding(
                                padding:
                                    EdgeInsets.only(
                                  right:
                                      8 * scale,
                                ),
                                child: Icon(
                                  Icons.close,
                                  size:
                                      20 * scale,
                                  color:
                                      Colors.black,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),

                  // =====================================
                  // FILTERS
                  // =====================================
                  _filterChip(
                    scale: scale,
                    left: 14,
                    width: 60,
                    text: 'All',
                  ),

                  _filterChip(
                    scale: scale,
                    left: 89,
                    width: 100,
                    text: 'Preparing',
                  ),

                  _filterChip(
                    scale: scale,
                    left: 204,
                    width: 60,
                    text: 'Ready',
                  ),

                  _filterChip(
                    scale: scale,
                    left: 279,
                    width: 100,
                    text: 'Completed',
                  ),

                  // =====================================
                  // ORDERS
                  // =====================================
                  if (orders.isEmpty)
                    Positioned(
                      left: 20 * scale,
                      top: 280 * scale,
                      width: 350 * scale,
                      height: 80 * scale,
                      child: Center(
                        child: Text(
                          'No orders found',
                          style: TextStyle(
                            fontFamily:
                                'Poppins',
                            fontWeight:
                                FontWeight.w400,
                            fontSize:
                                18 * scale,
                            color: _brown,
                          ),
                        ),
                      ),
                    ),

                  if (orders.isNotEmpty)
                    _orderCard(
                      scale: scale,
                      top: 219,
                      height: 168,
                      order: orders[0],
                    ),

                  if (orders.length > 1)
                    _orderCard(
                      scale: scale,
                      top: 413,
                      height: 168,
                      order: orders[1],
                    ),

                  if (orders.length > 2)
                    _orderCard(
                      scale: scale,
                      top: 607,
                      height: 172,
                      order: orders[2],
                    ),

                  // =====================================
                  // BOTTOM NAV
                  // =====================================
                  Positioned(
                    left: 0,
                    top: 788 * scale,
                    width: 390 * scale,
                    height: 60 * scale,
                    child: Container(
                      color: Colors.white,
                    ),
                  ),

                  // Orders active
                  Positioned(
                    left: 182 * scale,
                    top: 797 * scale,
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

                  _bottomNavItem(
                    scale: scale,
                    centerX: 47,
                    icon:
                        Icons.dashboard_outlined,
                    label: 'Dashboard',
                    onTap: _openDashboard,
                  ),

                  _bottomNavItem(
                    scale: scale,
                    centerX: 133,
                    icon:
                        Icons.settings_outlined,
                    label: 'Management',
                    onTap: _openManagement,
                  ),

                  _bottomNavItem(
                    scale: scale,
                    centerX: 203,
                    icon:
                        Icons.receipt_long_outlined,
                    label: 'Orders',
                    onTap: () {},
                  ),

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
      builder: (context) =>
          const AdminReportsScreen(),
    ),
  );
},
                  ),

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
  // FILTER CHIP
  // ============================================================

  Widget _filterChip({
    required double scale,
    required double left,
    required double width,
    required String text,
  }) {
    final bool selected =
        _selectedFilter == text;

    return Positioned(
      left: left * scale,
      top: 164 * scale,
      width: width * scale,
      height: 34 * scale,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () {
          setState(() {
            _selectedFilter = text;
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
          alignment: Alignment.center,
          child: Text(
            text,
            maxLines: 1,
            softWrap: false,
            style: TextStyle(
              fontFamily:
                  'Cormorant Garamond',
              fontWeight:
                  FontWeight.w600,
              fontSize: 16 * scale,
              height: 19 / 16,
              letterSpacing:
                  1.28 * scale,
              color: selected
                  ? Colors.white
                  : Colors.black,
            ),
          ),
        ),
      ),
    );
  }

  // ============================================================
  // ORDER CARD
  // ============================================================

  Widget _orderCard({
    required double scale,
    required double top,
    required double height,
    required Map<String, String> order,
  }) {
    final String status =
        order['status']!;

    return Positioned(
      left: 12 * scale,
      top: top * scale,
      width: 366 * scale,
      height: height * scale,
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
              left: 12 * scale,
              top: 5 * scale,
              width: 100 * scale,
              height: 18 * scale,
              child: Align(
                alignment:
                    Alignment.centerLeft,
                child: Text(
                  'ORDER ${order['number']}',
                  maxLines: 1,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontWeight:
                        FontWeight.w300,
                    fontSize: 12 * scale,
                    height: 18 / 12,
                    letterSpacing:
                        0.96 * scale,
                    color:
                        const MaterialColor(
                      0xD9000000,
                      {},
                    ),
                  ),
                ),
              ),
            ),

            // Customer name
            Positioned(
              left: 12 * scale,
              top: 27 * scale,
              width: 150 * scale,
              height: 21 * scale,
              child: Align(
                alignment:
                    Alignment.centerLeft,
                child: Text(
                  order['name']!,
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
                    color: Colors.black,
                  ),
                ),
              ),
            ),

            // Status
            Positioned(
              right: 10 * scale,
              top: 11 * scale,
              child: _statusBadge(
                scale: scale,
                status: status,
              ),
            ),

            // Divider 1
            Positioned(
              left: 12 * scale,
              top: 61 * scale,
              width: 320 * scale,
              height: 1 * scale,
              child: Container(
                color: _divider,
              ),
            ),

            // Items label
            Positioned(
              left: 12 * scale,
              top: 64 * scale,
              width: 50 * scale,
              height: 18 * scale,
              child: Text(
                'Items',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight:
                      FontWeight.w300,
                  fontSize: 12 * scale,
                  height: 18 / 12,
                  letterSpacing:
                      0.96 * scale,
                  color:
                      const MaterialColor(
                    0xD9000000,
                    {},
                  ),
                ),
              ),
            ),

            // Items
            Positioned(
              left: 12 * scale,
              top: 82 * scale,
              width: 145 * scale,
              height: 42 * scale,
              child: Text(
                order['items']!,
                maxLines: 2,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight:
                      FontWeight.w400,
                  fontSize: 12 * scale,
                  height: 18 / 12,
                  letterSpacing:
                      0.96 * scale,
                  color: Colors.black,
                ),
              ),
            ),

            // Time label
            Positioned(
              right: 12 * scale,
              top: 64 * scale,
              width: 55 * scale,
              height: 19 * scale,
              child: Text(
                'Time',
                textAlign: TextAlign.right,
                style: TextStyle(
                  fontFamily:
                      'Cormorant Garamond',
                  fontWeight:
                      FontWeight.w600,
                  fontSize: 16 * scale,
                  height: 19 / 16,
                  letterSpacing:
                      1.28 * scale,
                  color:
                      const MaterialColor(
                    0xA6000000,
                    {},
                  ),
                ),
              ),
            ),

            // Time
            Positioned(
              right: 12 * scale,
              top: 85 * scale,
              width: 100 * scale,
              height: 21 * scale,
              child: Text(
                order['time']!,
                textAlign: TextAlign.right,
                maxLines: 1,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight:
                      FontWeight.w300,
                  fontSize: 14 * scale,
                  height: 21 / 14,
                  letterSpacing:
                      1.12 * scale,
                  color: Colors.black,
                ),
              ),
            ),

            // Divider 2
            Positioned(
              left: 12 * scale,
              top: 127 * scale,
              width: 320 * scale,
              height: 1 * scale,
              child: Container(
                color: _divider,
              ),
            ),

            // Price
            Positioned(
              left: 20 * scale,
              top: 132 * scale,
              width: 65 * scale,
              height: 27 * scale,
              child: Align(
                alignment:
                    Alignment.centerLeft,
                child: Text(
                  order['price']!,
                  maxLines: 1,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontWeight:
                        FontWeight.w400,
                    fontSize: 18 * scale,
                    height: 27 / 18,
                    letterSpacing:
                        0.36 * scale,
                    color: _brown,
                  ),
                ),
              ),
            ),

            // View Details
            Positioned(
              left: 100 * scale,
              top: 133 * scale,
              width: 110 * scale,
              height: 28 * scale,
              child: GestureDetector(
                behavior:
                    HitTestBehavior.opaque,
                onTap: () {
                  _message(
                    'Order ${order['number']} details will be connected later.',
                  );
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(
                      color: _brown,
                      width: 1 * scale,
                    ),
                    borderRadius:
                        BorderRadius.circular(
                      8 * scale,
                    ),
                  ),
                  alignment: Alignment.center,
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

            // Update Status
            Positioned(
              left: 221 * scale,
              top: 133 * scale,
              width: 110 * scale,
              height: 28 * scale,
              child: GestureDetector(
                behavior:
                    HitTestBehavior.opaque,
                onTap: () {
                  _message(
                    'Order ${order['number']} status update will be connected later.',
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
          ],
        ),
      ),
    );
  }

  // ============================================================
  // STATUS BADGE
  // ============================================================

  Widget _statusBadge({
    required double scale,
    required String status,
  }) {
    if (status == 'Preparing') {
      return Container(
        width: 100 * scale,
        height: 34 * scale,
        decoration: BoxDecoration(
          color: _preparingBg,
          borderRadius:
              BorderRadius.circular(
            18 * scale,
          ),
        ),
        alignment: Alignment.center,
        child: Row(
          mainAxisAlignment:
              MainAxisAlignment.center,
          children: [
            Container(
              width: 10 * scale,
              height: 10 * scale,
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
      );
    }

    if (status == 'Ready') {
      return Container(
        width: 78 * scale,
        height: 26 * scale,
        decoration: BoxDecoration(
          color: _readyBg,
          borderRadius:
              BorderRadius.circular(
            18 * scale,
          ),
        ),
        alignment: Alignment.center,
        child: Text(
          'Ready',
          style: TextStyle(
            fontFamily: 'Poppins',
            fontWeight:
                FontWeight.w400,
            fontSize: 14 * scale,
            height: 21 / 14,
            letterSpacing:
                1.12 * scale,
            color: _readyGreen,
          ),
        ),
      );
    }

    return Container(
      width: 100 * scale,
      height: 34 * scale,
      decoration: BoxDecoration(
        color: _completedBg,
        borderRadius:
            BorderRadius.circular(
          18 * scale,
        ),
      ),
      alignment: Alignment.center,
      child: Text(
        'Completed',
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
      top: 792 * scale,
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