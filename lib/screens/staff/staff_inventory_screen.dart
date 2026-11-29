import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'staff_dashboard_screen.dart';
import 'staff_orders_screen.dart';
import 'staff_profile_screen.dart';

class StaffInventoryScreen extends StatefulWidget {
  const StaffInventoryScreen({super.key});

  @override
  State<StaffInventoryScreen> createState() =>
      _StaffInventoryScreenState();
}

class _StaffInventoryScreenState
    extends State<StaffInventoryScreen> {
  // ============================================================
  // COLORS
  // ============================================================

  static const MaterialColor _background =
      MaterialColor(0xFFF3E9D8, {});

  static const MaterialColor _brown =
      MaterialColor(0xFF3B2418, {});

  static const MaterialColor _darkBrown =
      MaterialColor(0xFF2B1B14, {});

  static const MaterialColor _textBrown =
      MaterialColor(0xFF422415, {});

  static const MaterialColor _secondaryText =
      MaterialColor(0xFF50443F, {});

  static const MaterialColor _headerBorder =
      MaterialColor(0xFFA58D7A, {});

  static const MaterialColor _searchBorder =
      MaterialColor(0xFFD5C6B5, {});

  static const MaterialColor _activeNav =
      MaterialColor(0xFFD0AE9B, {});

  static const MaterialColor _inStockBackground =
      MaterialColor(0xFFDCFCE7, {});

  static const MaterialColor _inStockText =
      MaterialColor(0xFF166534, {});

  static const MaterialColor _reorderBackground =
      MaterialColor(0xFFFFEDD5, {});

  static const MaterialColor _reorderText =
      MaterialColor(0xFF9A3412, {});

  static const MaterialColor _criticalBackground =
      MaterialColor(0xFFFEE2E2, {});

  static const MaterialColor _criticalText =
      MaterialColor(0xFF991B1B, {});

  static const MaterialColor _criticalAmount =
      MaterialColor(0xFFBA1A1A, {});

  final TextEditingController _searchController =
      TextEditingController();

  String _selectedFilter = 'All Items';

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
            const StaffDashboardScreen(),
      ),
    );
  }

  void _openOrders() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) =>
            const StaffOrdersScreen(),
      ),
    );
  }

  bool _matchesSearch(String value) {
    final String query =
        _searchController.text.trim().toLowerCase();

    if (query.isEmpty) {
      return true;
    }

    return value.toLowerCase().contains(query);
  }

  bool _showCoffeeBeans() {
    if (_selectedFilter != 'All Items' &&
        _selectedFilter != 'Consumables') {
      return false;
    }

    return _matchesSearch(
      'Coffee Beans coffee beans kg in stock',
    );
  }

  bool _showMilk() {
    if (_selectedFilter != 'All Items' &&
        _selectedFilter != 'Consumables') {
      return false;
    }

    return _matchesSearch(
      'Milk Whole Milk Cartons units reorder soon',
    );
  }

  bool _showCups() {
    if (_selectedFilter != 'All Items' &&
        _selectedFilter != 'Packing') {
      return false;
    }

    return _matchesSearch(
      'Cups 12oz Compostable pcs critical packing',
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

            final bool showCoffee = _showCoffeeBeans();
            final bool showMilk = _showMilk();
            final bool showCups = _showCups();

            final double coffeeTop = 209;
            final double milkTop = showCoffee ? 381 : 209;
            final double cupsTop = showMilk
                ? (showCoffee ? 584 : 412)
                : (showCoffee ? 381 : 209);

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
                    height: 47 * scale,
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'CAFFIORA',
                        maxLines: 1,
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

                  // Notification circle
                  Positioned(
                    left: 345 * scale,
                    top: 60 * scale,
                    width: 30 * scale,
                    height: 30 * scale,
                    child: GestureDetector(
                      behavior:
                          HitTestBehavior.opaque,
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
                  // SEARCH FIELD
                  // ==================================================
                  Positioned(
                    left: 8 * scale,
                    top: 114 * scale,
                    width: 360 * scale,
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
                            width: 10 * scale,
                          ),
                          Icon(
                            Icons.search,
                            size: 24 * scale,
                            color: Colors.black,
                          ),
                          SizedBox(
                            width: 8 * scale,
                          ),
                          Expanded(
                            child: TextField(
                              controller:
                                  _searchController,
                              maxLines: 1,
                              cursorColor:
                                  _darkBrown,
                              style: TextStyle(
                                fontFamily:
                                    'Cormorant Garamond',
                                fontWeight:
                                    FontWeight.w500,
                                fontSize:
                                    20 * scale,
                                height: 24 / 20,
                                letterSpacing:
                                    1.6 * scale,
                                color:
                                    Colors.black,
                              ),
                              decoration:
                                  InputDecoration(
                                isDense: true,
                                border:
                                    InputBorder.none,
                                enabledBorder:
                                    InputBorder.none,
                                focusedBorder:
                                    InputBorder.none,
                                contentPadding:
                                    EdgeInsets.zero,
                                hintText:
                                    'Search inventory...',
                                hintStyle:
                                    TextStyle(
                                  fontFamily:
                                      'Cormorant Garamond',
                                  fontWeight:
                                      FontWeight.w500,
                                  fontSize:
                                      20 * scale,
                                  height: 24 / 20,
                                  letterSpacing:
                                      1.6 * scale,
                                  color:
                                      const MaterialColor(
                                    0x99000000,
                                    {},
                                  ),
                                ),
                              ),
                            ),
                          ),
                          if (_searchController
                              .text.isNotEmpty)
                            GestureDetector(
                              behavior:
                                  HitTestBehavior
                                      .opaque,
                              onTap: () {
                                _searchController
                                    .clear();
                              },
                              child: Padding(
                                padding:
                                    EdgeInsets.symmetric(
                                  horizontal:
                                      8 * scale,
                                ),
                                child: Icon(
                                  Icons.close,
                                  size: 19 * scale,
                                  color:
                                      Colors.black,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),

                  // ==================================================
                  // FILTERS
                  // ==================================================
                  _filterButton(
                    scale: scale,
                    left: 8,
                    top: 171,
                    width: 103,
                    text: 'All Items',
                  ),

                  _filterButton(
                    scale: scale,
                    left: 130,
                    top: 171,
                    width: 130,
                    text: 'Consumables',
                  ),

                  _filterButton(
                    scale: scale,
                    left: 282,
                    top: 171,
                    width: 100,
                    text: 'Packing',
                  ),

                  // ==================================================
                  // INVENTORY CARDS
                  // ==================================================

                  if (showCoffee)
  _coffeeBeansCard(scale, coffeeTop),

if (showMilk)
  _milkCard(scale, milkTop),

if (showCups)
  _cupsCard(scale, cupsTop),

                  // ==================================================
                  // BOTTOM NAVIGATION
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

                  // Active Inventory background
                  Positioned(
                    left: 221.75 * scale,
                    top: 792 * scale,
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
                    centerX: 48.75,
                    icon:
                        Icons.dashboard_outlined,
                    label: 'Dashboard',
                    onTap: _openDashboard,
                  ),

                  _bottomNavItem(
                    scale: scale,
                    centerX: 146.25,
                    icon:
                        Icons.receipt_long_outlined,
                    label: 'Orders',
                    onTap: _openOrders,
                  ),

                  _bottomNavItem(
                    scale: scale,
                    centerX: 243.75,
                    icon: Icons.inventory_2_outlined,
                    label: 'Inventory',
                    onTap: () {},
                  ),

                  _bottomNavItem(
                    scale: scale,
                    centerX: 341.25,
                    icon: Icons
                        .account_circle_outlined,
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

  // ============================================================
  // FILTER BUTTON
  // ============================================================

  Widget _filterButton({
    required double scale,
    required double left,
    required double top,
    required double width,
    required String text,
  }) {
    final bool selected =
        _selectedFilter == text;

    return Positioned(
      left: left * scale,
      top: top * scale,
      width: width * scale,
      height: 31 * scale,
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
                ? _darkBrown
                : Colors.transparent,
            border: Border.all(
              color: _darkBrown,
              width: selected
                  ? 0
                  : 1.3 * scale,
            ),
            borderRadius:
                BorderRadius.circular(
              20 * scale,
            ),
          ),
          alignment: Alignment.center,
          child: Text(
            text,
            maxLines: 1,
            style: TextStyle(
              fontFamily: 'Cormorant Garamond',
              fontWeight: FontWeight.w500,
              fontSize: 18 * scale,
              height: 22 / 18,
              letterSpacing: 1.44 * scale,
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
  // COFFEE BEANS CARD
  // ============================================================

  Widget _coffeeBeansCard(double scale, double top) {
    return Positioned(
      left: 20 * scale,
      top: top * scale,
      width: 350 * scale,
      height: 149 * scale,
      child: Container(
        padding: EdgeInsets.all(
          20 * scale,
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius:
              BorderRadius.circular(
            20 * scale,
          ),
          boxShadow: [
            BoxShadow(
              color: const MaterialColor(
                0x145B3A29,
                {},
              ),
              offset: Offset(
                0,
                4 * scale,
              ),
              blurRadius: 20 * scale,
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 24 * scale,
              child: Row(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Text(
                      'Coffee Beans',
                      maxLines: 1,
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontWeight:
                            FontWeight.w600,
                        fontSize: 18 * scale,
                        height: 24 / 18,
                        color: _textBrown,
                      ),
                    ),
                  ),
                  _statusBadge(
                    scale: scale,
                    width: 86.05,
                    background:
                        _inStockBackground,
                    foreground:
                        _inStockText,
                    text: 'IN STOCK',
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 8 * scale,
            ),
            Expanded(
              child: Row(
                crossAxisAlignment:
                    CrossAxisAlignment.end,
                children: [
                  _quantity(
                    scale: scale,
                    amount: '12.5',
                    unit: 'kg',
                    critical: false,
                  ),
                  const Spacer(),
                  Padding(
                    padding: EdgeInsets.only(
                      bottom: 4 * scale,
                    ),
                    child: Text(
                      'Target: 20kg',
                      maxLines: 1,
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontWeight:
                            FontWeight.w400,
                        fontSize: 14 * scale,
                        height: 20 / 14,
                        color:
                            _secondaryText,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ============================================================
  // MILK CARD
  // ============================================================

  Widget _milkCard(double scale, double top) {
    return Positioned(
      left: 20 * scale,
      top: top * scale,
      width: 350 * scale,
      height: 170 * scale,
      child: Container(
        padding: EdgeInsets.all(
          20 * scale,
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius:
              BorderRadius.circular(
            20 * scale,
          ),
          boxShadow: [
            BoxShadow(
              color: const MaterialColor(
                0x145B3A29,
                {},
              ),
              offset: Offset(
                0,
                4 * scale,
              ),
              blurRadius: 20 * scale,
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 48 * scale,
              child: Row(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment
                              .start,
                      children: [
                        Text(
                          'Milk',
                          maxLines: 1,
                          style: TextStyle(
                            fontFamily:
                                'Inter',
                            fontWeight:
                                FontWeight
                                    .w600,
                            fontSize:
                                18 * scale,
                            height: 24 / 18,
                            color:
                                _textBrown,
                          ),
                        ),
                        Text(
                          'Whole Milk (Cartons)',
                          maxLines: 1,
                          style: TextStyle(
                            fontFamily:
                                'Inter',
                            fontWeight:
                                FontWeight
                                    .w400,
                            fontSize:
                                14 * scale,
                            height: 20 / 14,
                            color:
                                _secondaryText,
                          ),
                        ),
                      ],
                    ),
                  ),
                  _statusBadge(
                    scale: scale,
                    width: 125.5,
                    background:
                        _reorderBackground,
                    foreground:
                        _reorderText,
                    text: 'REORDER SOON',
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 8 * scale,
            ),
            Expanded(
              child: Row(
                crossAxisAlignment:
                    CrossAxisAlignment.end,
                children: [
                  _quantity(
                    scale: scale,
                    amount: '8',
                    unit: 'units',
                    critical: false,
                  ),
                  const Spacer(),
                  Padding(
                    padding: EdgeInsets.only(
                      bottom: 4 * scale,
                    ),
                    child: Text(
                      'Target: 30 units',
                      maxLines: 1,
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontWeight:
                            FontWeight.w400,
                        fontSize: 14 * scale,
                        height: 20 / 14,
                        color:
                            _secondaryText,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ============================================================
  // CUPS CARD
  // ============================================================

  Widget _cupsCard(double scale, double top) {
    return Positioned(
      left: 20 * scale,
      top: top * scale,
      width: 350 * scale,
      height: 177 * scale,
      child: Container(
        padding: EdgeInsets.all(
          20 * scale,
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius:
              BorderRadius.circular(
            20 * scale,
          ),
          boxShadow: [
            BoxShadow(
              color: const MaterialColor(
                0x145B3A29,
                {},
              ),
              offset: Offset(
                0,
                4 * scale,
              ),
              blurRadius: 20 * scale,
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 48 * scale,
              child: Row(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment
                              .start,
                      children: [
                        Text(
                          'Cups',
                          maxLines: 1,
                          style: TextStyle(
                            fontFamily:
                                'Inter',
                            fontWeight:
                                FontWeight
                                    .w600,
                            fontSize:
                                18 * scale,
                            height: 24 / 18,
                            color:
                                _textBrown,
                          ),
                        ),
                        Text(
                          '12oz Compostable',
                          maxLines: 1,
                          style: TextStyle(
                            fontFamily:
                                'Inter',
                            fontWeight:
                                FontWeight
                                    .w400,
                            fontSize:
                                14 * scale,
                            height: 20 / 14,
                            color:
                                _secondaryText,
                          ),
                        ),
                      ],
                    ),
                  ),
                  _statusBadge(
                    scale: scale,
                    width: 84.11,
                    background:
                        _criticalBackground,
                    foreground:
                        _criticalText,
                    text: 'CRITICAL',
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 8 * scale,
            ),
            Expanded(
              child: Row(
                crossAxisAlignment:
                    CrossAxisAlignment.end,
                children: [
                  _quantity(
                    scale: scale,
                    amount: '42',
                    unit: 'pcs',
                    critical: true,
                  ),
                  const Spacer(),
                  Padding(
                    padding: EdgeInsets.only(
                      bottom: 4 * scale,
                    ),
                    child: Text(
                      'Target: 1000 pcs',
                      maxLines: 1,
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontWeight:
                            FontWeight.w400,
                        fontSize: 14 * scale,
                        height: 20 / 14,
                        color:
                            _secondaryText,
                      ),
                    ),
                  ),
                ],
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
    required double width,
    required MaterialColor background,
    required MaterialColor foreground,
    required String text,
  }) {
    return Container(
      width: width * scale,
      height: 24 * scale,
      padding: EdgeInsets.symmetric(
        horizontal: 8 * scale,
      ),
      decoration: BoxDecoration(
        color: background,
        borderRadius:
            BorderRadius.circular(
          9999 * scale,
        ),
      ),
      alignment: Alignment.center,
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Text(
          text,
          maxLines: 1,
          style: TextStyle(
            fontFamily: 'Inter',
            fontWeight: FontWeight.w600,
            fontSize: 12 * scale,
            height: 16 / 12,
            letterSpacing: 0.6 * scale,
            color: foreground,
          ),
        ),
      ),
    );
  }

  // ============================================================
  // QUANTITY
  // ============================================================

  Widget _quantity({
    required double scale,
    required String amount,
    required String unit,
    required bool critical,
  }) {
    return SizedBox(
      height: 40 * scale,
      child: Row(
        crossAxisAlignment:
            CrossAxisAlignment.end,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            amount,
            maxLines: 1,
            style: TextStyle(
              fontFamily:
                  'Cormorant Garamond',
              fontWeight: FontWeight.w500,
              fontSize: 32 * scale,
              height: 40 / 32,
              letterSpacing: -0.64 * scale,
              color: critical
                  ? _criticalAmount
                  : _textBrown,
            ),
          ),
          SizedBox(
            width: 4 * scale,
          ),
          Padding(
            padding: EdgeInsets.only(
              bottom: 2 * scale,
            ),
            child: Text(
              unit,
              maxLines: 1,
              style: TextStyle(
                fontFamily:
                    'Cormorant Garamond',
                fontWeight:
                    FontWeight.w400,
                fontSize: 16 * scale,
                height: 24 / 16,
                letterSpacing:
                    -0.64 * scale,
                color: critical
                    ? _secondaryText
                    : _textBrown,
              ),
            ),
          ),
        ],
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