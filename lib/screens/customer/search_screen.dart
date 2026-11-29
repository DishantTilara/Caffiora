import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'home_screen.dart';
import 'menu_screen.dart';
import 'cart_screen.dart';
import 'profile_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();

  final List<String> _popularSearches = [
    'Espresso',
    'Latte',
    'Cappuccino',
    'Cold Brew',
    'Mocha',
    'Americano',
  ];

  final List<String> _recentSearches = [
    'Velvet Espresso',
    'Italian Roast',
    'Caramel Macchiato',
  ];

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

  void _setSearch(String value) {
    setState(() {
      _searchController.text = value;
      _searchController.selection = TextSelection.fromPosition(
        TextPosition(offset: _searchController.text.length),
      );
    });
  }

  void _clearSearch() {
    setState(() {
      _searchController.clear();
    });
  }

  void _openHome() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => const HomeScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: const MaterialColor(
        0xFFF3E9D8,
        {},
      ),
      body: Center(
        child: AspectRatio(
          aspectRatio: 390 / 844,
          child: LayoutBuilder(
            builder: (context, constraints) {
              final double scale = constraints.maxWidth / 390;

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
                          color: const MaterialColor(
                            0xFFA58D7A,
                            {},
                          ),
                          width: 0.7 * scale,
                        ),
                      ),
                    ),
                  ),

                  // =====================================
                  // CAFFIORA
                  // =====================================
                  Positioned(
                    left: 0,
                    top: 46 * scale,
                    width: 198 * scale,
                    height: 46 * scale,
                    child: Center(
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
                          color: const MaterialColor(
                            0xFF3B2418,
                            {},
                          ),
                        ),
                      ),
                    ),
                  ),

                  // =====================================
                  // NOTIFICATION CIRCLE
                  // =====================================
                  Positioned(
                    left: 346 * scale,
                    top: 47 * scale,
                    width: 42 * scale,
                    height: 42 * scale,
                    child: Container(
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: MaterialColor(
                          0x6BD9B27C,
                          {},
                        ),
                      ),
                    ),
                  ),

                  // =====================================
                  // NOTIFICATION ICON
                  // =====================================
                  Positioned(
                    left: 355 * scale,
                    top: 56 * scale,
                    width: 24 * scale,
                    height: 24 * scale,
                    child: Icon(
                      Icons.notifications_none_rounded,
                      size: 24 * scale,
                      color: const MaterialColor(
                        0xFF1D1B20,
                        {},
                      ),
                    ),
                  ),

                  // =====================================
                  // NOTIFICATION RED DOT
                  // =====================================
                  Positioned(
                    left: 370 * scale,
                    top: 54 * scale,
                    width: 8 * scale,
                    height: 8 * scale,
                    child: Container(
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: MaterialColor(
                          0xFFD94F4F,
                          {},
                        ),
                      ),
                    ),
                  ),

                  // =====================================
                  // SEARCH BOX
                  // =====================================
                  Positioned(
                    left: 24 * scale,
                    top: 124 * scale,
                    width: 342 * scale,
                    height: 52 * scale,
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(
                          16 * scale,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(
                              alpha: 0.06,
                            ),
                            offset: Offset(
                              0,
                              4 * scale,
                            ),
                            blurRadius: 14 * scale,
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          SizedBox(
                            width: 16 * scale,
                          ),
                          Icon(
                            Icons.search_rounded,
                            size: 22 * scale,
                            color: const MaterialColor(
                              0xFF8C7460,
                              {},
                            ),
                          ),
                          SizedBox(
                            width: 8 * scale,
                          ),
                          Expanded(
                            child: TextField(
                              controller: _searchController,
                              onChanged: (_) {
                                setState(() {});
                              },
                              textInputAction: TextInputAction.search,
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontWeight: FontWeight.w500,
                                fontSize: 15 * scale,
                                letterSpacing: 1.2 * scale,
                                color: const MaterialColor(
                                  0xFF3B2418,
                                  {},
                                ),
                              ),
                              decoration: InputDecoration(
                                isDense: true,
                                border: InputBorder.none,
                                hintText: 'Search coffee...',
                                hintStyle: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontWeight: FontWeight.w500,
                                  fontSize: 15 * scale,
                                  letterSpacing: 1.2 * scale,
                                  color: const MaterialColor(
                                    0xFF8C7460,
                                    {},
                                  ),
                                ),
                              ),
                            ),
                          ),
                          GestureDetector(
                            behavior: HitTestBehavior.opaque,
                            onTap: _clearSearch,
                            child: SizedBox(
                              width: 42 * scale,
                              height: 52 * scale,
                              child: Center(
                                child: Text(
                                  '×',
                                  style: TextStyle(
                                    fontFamily: 'Poppins',
                                    fontWeight: FontWeight.w500,
                                    fontSize: 20 * scale,
                                    color: const MaterialColor(
                                      0xFF8C7460,
                                      {},
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // =====================================
                  // POPULAR SEARCHES TITLE
                  // =====================================
                  Positioned(
                    left: 24 * scale,
                    top: 200 * scale,
                    width: 204 * scale,
                    height: 29 * scale,
                    child: Text(
                      'Popular Searches',
                      maxLines: 1,
                      softWrap: false,
                      style: TextStyle(
                        fontFamily: 'Playfair Display',
                        fontWeight: FontWeight.w700,
                        fontSize: 22 * scale,
                        height: 29 / 22,
                        letterSpacing: 1.76 * scale,
                        color: const MaterialColor(
                          0xFF2E1E16,
                          {},
                        ),
                      ),
                    ),
                  ),

                  // =====================================
                  // POPULAR SEARCH CHIPS
                  // =====================================
                  Positioned(
                    left: 24 * scale,
                    top: 240 * scale,
                    width: 88 * scale,
                    height: 36 * scale,
                    child: _SearchChip(
                      scale: scale,
                      text: _popularSearches[0],
                      onTap: () => _setSearch(
                        _popularSearches[0],
                      ),
                    ),
                  ),

                  Positioned(
                    left: 122 * scale,
                    top: 240 * scale,
                    width: 70 * scale,
                    height: 36 * scale,
                    child: _SearchChip(
                      scale: scale,
                      text: _popularSearches[1],
                      onTap: () => _setSearch(
                        _popularSearches[1],
                      ),
                    ),
                  ),

                  Positioned(
                    left: 202 * scale,
                    top: 240 * scale,
                    width: 112 * scale,
                    height: 36 * scale,
                    child: _SearchChip(
                      scale: scale,
                      text: _popularSearches[2],
                      onTap: () => _setSearch(
                        _popularSearches[2],
                      ),
                    ),
                  ),

                  Positioned(
                    left: 24 * scale,
                    top: 288 * scale,
                    width: 102 * scale,
                    height: 36 * scale,
                    child: _SearchChip(
                      scale: scale,
                      text: _popularSearches[3],
                      onTap: () => _setSearch(
                        _popularSearches[3],
                      ),
                    ),
                  ),

                  Positioned(
                    left: 136 * scale,
                    top: 288 * scale,
                    width: 74 * scale,
                    height: 36 * scale,
                    child: _SearchChip(
                      scale: scale,
                      text: _popularSearches[4],
                      onTap: () => _setSearch(
                        _popularSearches[4],
                      ),
                    ),
                  ),

                  Positioned(
                    left: 220 * scale,
                    top: 288 * scale,
                    width: 108 * scale,
                    height: 36 * scale,
                    child: _SearchChip(
                      scale: scale,
                      text: _popularSearches[5],
                      onTap: () => _setSearch(
                        _popularSearches[5],
                      ),
                    ),
                  ),

                  // =====================================
                  // RECENT SEARCHES TITLE
                  // =====================================
                  Positioned(
                    left: 24 * scale,
                    top: 352 * scale,
                    width: 190 * scale,
                    height: 29 * scale,
                    child: Text(
                      'Recent Searches',
                      maxLines: 1,
                      softWrap: false,
                      style: TextStyle(
                        fontFamily: 'Playfair Display',
                        fontWeight: FontWeight.w700,
                        fontSize: 22 * scale,
                        height: 29 / 22,
                        letterSpacing: 1.76 * scale,
                        color: const MaterialColor(
                          0xFF2E1E16,
                          {},
                        ),
                      ),
                    ),
                  ),

                  // =====================================
                  // RECENT SEARCH ROWS
                  // =====================================
                  Positioned(
                    left: 24 * scale,
                    top: 388 * scale,
                    width: 342 * scale,
                    height: 38 * scale,
                    child: _RecentSearchRow(
                      scale: scale,
                      title: _recentSearches[0],
                      onTap: () => _setSearch(
                        _recentSearches[0],
                      ),
                    ),
                  ),

                  Positioned(
                    left: 24 * scale,
                    top: 434 * scale,
                    width: 342 * scale,
                    height: 38 * scale,
                    child: _RecentSearchRow(
                      scale: scale,
                      title: _recentSearches[1],
                      onTap: () => _setSearch(
                        _recentSearches[1],
                      ),
                    ),
                  ),

                  Positioned(
                    left: 24 * scale,
                    top: 480 * scale,
                    width: 342 * scale,
                    height: 38 * scale,
                    child: _RecentSearchRow(
                      scale: scale,
                      title: _recentSearches[2],
                      onTap: () => _setSearch(
                        _recentSearches[2],
                      ),
                    ),
                  ),

                  // =====================================
                  // DIVIDER
                  // =====================================
                  Positioned(
                    left: 24 * scale,
                    top: 540 * scale,
                    width: 342 * scale,
                    height: 1 * scale,
                    child: Container(
                      color: const MaterialColor(
                        0xFFDDD1C3,
                        {},
                      ),
                    ),
                  ),

                  // =====================================
                  // TRENDING TODAY TITLE
                  // =====================================
                  Positioned(
                    left: 24 * scale,
                    top: 560 * scale,
                    width: 185 * scale,
                    height: 29 * scale,
                    child: Text(
                      'Trending Today',
                      maxLines: 1,
                      softWrap: false,
                      style: TextStyle(
                        fontFamily: 'Playfair Display',
                        fontWeight: FontWeight.w700,
                        fontSize: 22 * scale,
                        height: 29 / 22,
                        letterSpacing: 1.76 * scale,
                        color: const MaterialColor(
                          0xFF2E1E16,
                          {},
                        ),
                      ),
                    ),
                  ),

                  // =====================================
                  // TRENDING CARD
                  // =====================================
                  Positioned(
                    left: 24 * scale,
                    top: 602 * scale,
                    width: 342 * scale,
                    height: 110 * scale,
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(
                          20 * scale,
                        ),
                      ),
                    ),
                  ),

                  // Trending image
                  Positioned(
                    left: 24 * scale,
                    top: 602 * scale,
                    width: 120 * scale,
                    height: 110 * scale,
                    child: ClipRRect(
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(
                          20 * scale,
                        ),
                        bottomLeft: Radius.circular(
                          20 * scale,
                        ),
                      ),
                      child: Image.asset(
                        'lib/assets/images/trending_velvet_espresso.png',
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),

                  // Velvet Espresso
                  Positioned(
                    left: 154 * scale,
                    top: 606 * scale,
                    width: 202 * scale,
                    height: 32 * scale,
                    child: Center(
                      child: Text(
                        'Velvet Espresso',
                        maxLines: 1,
                        softWrap: false,
                        style: TextStyle(
                          fontFamily: 'Cormorant Upright',
                          fontWeight: FontWeight.w700,
                          fontSize: 24 * scale,
                          height: 29 / 24,
                          letterSpacing: 1.92 * scale,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ),

                  // Rich Smooth Premium
                  Positioned(
                    left: 159 * scale,
                    top: 652 * scale,
                    width: 197 * scale,
                    height: 18 * scale,
                    child: Center(
                      child: Text(
                        'Rich • Smooth • Premium',
                        maxLines: 1,
                        softWrap: false,
                        style: TextStyle(
                          fontFamily: 'David Libre',
                          fontWeight: FontWeight.w400,
                          fontSize: 16 * scale,
                          height: 1,
                          letterSpacing: 1.28 * scale,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ),

                  // Price
                  Positioned(
                    left: 166 * scale,
                    top: 686 * scale,
                    width: 55 * scale,
                    height: 22 * scale,
                    child: Center(
                      child: Text(
                        '₹279',
                        maxLines: 1,
                        softWrap: false,
                        style: TextStyle(
                          fontFamily: 'Lora',
                          fontWeight: FontWeight.w500,
                          fontSize: 14 * scale,
                          height: 18 / 14,
                          letterSpacing: 1.12 * scale,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ),

                  // Add to cart
                  Positioned(
                    left: 241 * scale,
                    top: 685 * scale,
                    width: 96 * scale,
                    height: 23 * scale,
                    child: Material(
                      color: const MaterialColor(
                        0xFF452B19,
                        {},
                      ),
                      borderRadius: BorderRadius.circular(
                        20 * scale,
                      ),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(
                          20 * scale,
                        ),
                        onTap: () {
                          ScaffoldMessenger.of(context)
                            ..hideCurrentSnackBar()
                            ..showSnackBar(
                              const SnackBar(
                                content: Text(
                                  'Velvet Espresso added to cart',
                                ),
                                duration: Duration(
                                  milliseconds: 1200,
                                ),
                              ),
                            );
                        },
                        child: Center(
                          child: Text(
                            'Add To Cart',
                            maxLines: 1,
                            softWrap: false,
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w500,
                              fontSize: 10 * scale,
                              height: 15 / 10,
                              letterSpacing: 0.8 * scale,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),

                  // =====================================
                  // BOTTOM NAV BACKGROUND
                  // =====================================
                  Positioned(
                    left: 0,
                    top: 764 * scale,
                    width: 390 * scale,
                    height: 80 * scale,
                    child: Container(
                      color: Colors.white,
                    ),
                  ),

                  // =====================================
                  // HOME
                  // =====================================
                  Positioned(
                    left: 10 * scale,
                    top: 770 * scale,
                    width: 78 * scale,
                    height: 64 * scale,
                    child: _BottomNavItem(
                      scale: scale,
                      icon: Icons.home_outlined,
                      title: 'Home',
                      active: true,
                      onTap: _openHome,
                    ),
                  ),
// =====================================
// MENU
// =====================================
Positioned(
  left: 105 * scale,
  top: 770 * scale,
  width: 78 * scale,
  height: 64 * scale,
  child: _BottomNavItem(
    scale: scale,
    icon: Icons.menu_rounded,
    title: 'Menu',
    onTap: () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const MenuScreen(),
        ),
      );
    },
  ),
),
                  // =====================================
                  // CART
                  // =====================================
                  Positioned(
                    left: 203 * scale,
                    top: 770 * scale,
                    width: 78 * scale,
                    height: 64 * scale,
                    child: _BottomNavItem(
                      scale: scale,
                      icon: Icons.shopping_cart_outlined,
                      title: 'Cart',
                      onTap: () {
  Navigator.pushReplacement(
    context,
    MaterialPageRoute(
      builder: (context) => const CartScreen(),
    ),
  );
},
                    ),
                  ),

                  // =====================================
                  // PROFILE
                  // =====================================
                  Positioned(
                    left: 300 * scale,
                    top: 770 * scale,
                    width: 78 * scale,
                    height: 64 * scale,
                    child: _BottomNavItem(
                      scale: scale,
                      icon: Icons.account_circle_outlined,
                      title: 'Profile',
                      onTap: () {
  Navigator.pushReplacement(
    context,
    MaterialPageRoute(
      builder: (context) => const ProfileScreen(),
    ),
  );
},
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

// =======================================================
// POPULAR SEARCH CHIP
// =======================================================

class _SearchChip extends StatelessWidget {
  final double scale;
  final String text;
  final VoidCallback onTap;

  const _SearchChip({
    required this.scale,
    required this.text,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(
        18 * scale,
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(
          18 * scale,
        ),
        onTap: onTap,
        child: Center(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              text,
              maxLines: 1,
              style: TextStyle(
                fontFamily: 'Poppins',
                fontWeight: FontWeight.w500,
                fontSize: 14 * scale,
                height: 21 / 14,
                letterSpacing: 1.12 * scale,
                color: const MaterialColor(
                  0xFF6F4E37,
                  {},
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// =======================================================
// RECENT SEARCH ROW
// =======================================================

class _RecentSearchRow extends StatelessWidget {
  final double scale;
  final String title;
  final VoidCallback onTap;

  const _RecentSearchRow({
    required this.scale,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Row(
        children: [
          SizedBox(
            width: 2 * scale,
          ),
          Icon(
            Icons.history_rounded,
            size: 18 * scale,
            color: Colors.black,
          ),
          SizedBox(
            width: 12 * scale,
          ),
          Text(
            title,
            maxLines: 1,
            softWrap: false,
            style: TextStyle(
              fontFamily: 'Playfair Display',
              fontWeight: FontWeight.w400,
              fontSize: 14 * scale,
              height: 19 / 14,
              letterSpacing: 1.12 * scale,
              color: Colors.black,
            ),
          ),
          const Spacer(),
          Icon(
            Icons.arrow_forward_rounded,
            size: 20 * scale,
            color: Colors.black,
          ),
        ],
      ),
    );
  }
}

// =======================================================
// BOTTOM NAVIGATION ITEM
// =======================================================

class _BottomNavItem extends StatelessWidget {
  final double scale;
  final IconData icon;
  final String title;
  final bool active;
  final VoidCallback onTap;

  const _BottomNavItem({
    required this.scale,
    required this.icon,
    required this.title,
    required this.onTap,
    this.active = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Container(
            width: 36 * scale,
            height: 32 * scale,
            alignment: Alignment.center,
            decoration: active
                ? BoxDecoration(
                    borderRadius: BorderRadius.circular(
                      16 * scale,
                    ),
                    color: const MaterialColor(
                      0x33D9B27C,
                      {},
                    ),
                  )
                : null,
            child: Icon(
              icon,
              size: 24 * scale,
              color: const MaterialColor(
                0xFF1E1E1E,
                {},
              ),
            ),
          ),
          SizedBox(
            height: 2 * scale,
          ),
          Text(
            title,
            maxLines: 1,
            softWrap: false,
            style: TextStyle(
              fontFamily: 'Inter',
              fontWeight: FontWeight.w500,
              fontSize: 12 * scale,
              height: 15 / 12,
              color: const MaterialColor(
                0xFF2B1B14,
                {},
              ),
            ),
          ),
        ],
      ),
    );
  }
}