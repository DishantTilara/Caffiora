import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'search_screen.dart';
import 'menu_screen.dart';
import 'cart_screen.dart';
import 'profile_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();

    SystemChrome.setEnabledSystemUIMode(
      SystemUiMode.immersiveSticky,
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
              final double scale =
                  constraints.maxWidth / 390;

              return Stack(
                children: [
                  // =====================================
                  // TOP WHITE HEADER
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
                  // NOTIFICATION BACKGROUND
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
                  // RED NOTIFICATION DOT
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
                  // TAGLINE
                  // =====================================
                  Positioned(
                    left: 20 * scale,
                    top: 104 * scale,
                    width: 309 * scale,
                    height: 19 * scale,
                    child: Text(
                      'Brewed Fresh. Served with Elegance.',
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      softWrap: false,
                      style: TextStyle(
                        fontFamily: 'Cormorant Upright',
                        fontWeight: FontWeight.w500,
                        fontSize: 16 * scale,
                        height: 19 / 16,
                        letterSpacing: 2.56 * scale,
                        color: Colors.black,
                      ),
                    ),
                  ),

                  // =====================================
                  // SEARCH
                  // =====================================
                  Positioned(
                    left: 348 * scale,
                    top: 95 * scale,
                    width: 40 * scale,
                    height: 40 * scale,
                    child: IconButton(
                      padding: EdgeInsets.zero,
                      splashRadius: 20 * scale,
                      onPressed: () {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => const SearchScreen(),
    ),
  );
},
                      icon: Icon(
                        Icons.search_rounded,
                        size: 25 * scale,
                        color: const MaterialColor(
                          0xFF8C7460,
                          {},
                        ),
                      ),
                    ),
                  ),

                  // =====================================
                  // HERO IMAGE
                  // =====================================
                  Positioned(
                    left: 20 * scale,
                    top: 140 * scale,
                    width: 350 * scale,
                    height: 260 * scale,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(
                        28 * scale,
                      ),
                      child: Image.asset(
                        'lib/assets/images/velvet_espresso.png',
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),

                  // =====================================
                  // HERO SUBTLE OVERLAY
                  // =====================================
                  Positioned(
                    left: 20 * scale,
                    top: 140 * scale,
                    width: 350 * scale,
                    height: 260 * scale,
                    child: IgnorePointer(
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius:
                              BorderRadius.circular(
                            28 * scale,
                          ),
                          color: Colors.white.withValues(
                            alpha: 0.05,
                          ),
                        ),
                      ),
                    ),
                  ),

                  // =====================================
                  // SIGNATURE BLEND
                  // =====================================
                  Positioned(
                    left: 46 * scale,
                    top: 165 * scale,
                    width: 123 * scale,
                    height: 15 * scale,
                    child: Text(
                      'SIGNATURE BLEND',
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      softWrap: false,
                      style: TextStyle(
                        fontFamily: 'Montserrat',
                        fontWeight: FontWeight.w600,
                        fontSize: 12 * scale,
                        height: 15 / 12,
                        letterSpacing: 0.24 * scale,
                        color: const MaterialColor(
                          0xFFD9B27C,
                          {},
                        ),
                      ),
                    ),
                  ),

                  // =====================================
                  // VELVET ESPRESSO
                  // =====================================
                  Positioned(
                    left: 44 * scale,
                    top: 200 * scale,
                    width: 146 * scale,
                    height: 76 * scale,
                    child: Text(
                      'Velvet\nEspresso',
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      style: TextStyle(
                        fontFamily: 'Playfair Display',
                        fontWeight: FontWeight.w700,
                        fontSize: 34 * scale,
                        height: 38 / 34,
                        letterSpacing: 0.68 * scale,
                        color: Colors.white,
                      ),
                    ),
                  ),

                  // =====================================
                  // HERO DESCRIPTION
                  // =====================================
                  Positioned(
                    left: 44 * scale,
                    top: 280 * scale,
                    width: 189 * scale,
                    height: 34 * scale,
                    child: Text(
                      'A rich handcrafted coffee\n'
                      'experience beyond ordinary.',
                      maxLines: 2,
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w400,
                        fontSize: 14 * scale,
                        height: 17 / 14,
                        color: const MaterialColor(
                          0xFFF5EDE3,
                          {},
                        ),
                      ),
                    ),
                  ),

                  // =====================================
                  // EXPLORE COFFEE BUTTON
                  // =====================================
                  Positioned(
                    left: 31 * scale,
                    top: 344 * scale,
                    width: 150 * scale,
                    height: 45 * scale,
                    child: Material(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(
                        22 * scale,
                      ),
                      child: InkWell(
                        borderRadius:
                            BorderRadius.circular(
                          22 * scale,
                        ),
  onTap: () {},
                        child: Center(
                          child: Text(
                            'Explore Coffee',
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontWeight:
                                  FontWeight.w600,
                              fontSize: 14 * scale,
                              height: 17 / 14,
                              color:
                                  const MaterialColor(
                                0xFF2B1B14,
                                {},
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),

                  // =====================================
                  // EXPLORE CATEGORIES
                  // =====================================
                  Positioned(
                    left: 24 * scale,
                    top: 430 * scale,
                    width: 150 * scale,
                    height: 20 * scale,
                    child: Text(
                      'Explore Categories',
                      maxLines: 1,
                      softWrap: false,
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w600,
                        fontSize: 14 * scale,
                        height: 17 / 14,
                        color: Colors.black,
                      ),
                    ),
                  ),

                  // =====================================
                  // ESPRESSO CATEGORY
                  // =====================================
                  Positioned(
                    left: 24 * scale,
                    top: 470 * scale,
                    width: 100 * scale,
                    height: 90 * scale,
                    child: _CategoryCard(
                      scale: scale,
                      icon: Icons.coffee_outlined,
                      title: 'Espresso Bar',
                    ),
                  ),

                  // =====================================
                  // BAKERY CATEGORY
                  // =====================================
                  Positioned(
                    left: 145 * scale,
                    top: 470 * scale,
                    width: 100 * scale,
                    height: 90 * scale,
                    child: _CategoryCard(
                      scale: scale,
                      icon: Icons.bakery_dining_outlined,
                      title: 'Bakery',
                    ),
                  ),

                  // =====================================
                  // COLD BREW CATEGORY
                  // =====================================
                  Positioned(
                    left: 266 * scale,
                    top: 470 * scale,
                    width: 100 * scale,
                    height: 90 * scale,
                    child: _CategoryCard(
                      scale: scale,
                      icon: Icons.local_cafe_outlined,
                      title: 'Cold Brew',
                    ),
                  ),

                  // =====================================
                  // TODAY'S SELECTION
                  // =====================================
                  Positioned(
                    left: 24 * scale,
                    top: 585 * scale,
                    width: 190 * scale,
                    height: 29 * scale,
                    child: Text(
                      "Today's Selection",
                      maxLines: 1,
                      softWrap: false,
                      style: TextStyle(
                        fontFamily: 'Playfair Display',
                        fontWeight: FontWeight.w700,
                        fontSize: 22 * scale,
                        height: 29 / 22,
                        color: Colors.black,
                      ),
                    ),
                  ),

                  // =====================================
                  // ITALIAN ROAST CARD
                  // =====================================
                  Positioned(
                    left: 24 * scale,
                    top: 625 * scale,
                    width: 160 * scale,
                    height: 120 * scale,
                    child: _CoffeeCard(
                      scale: scale,
                      image:
                          'lib/assets/images/italian_roast.png',
                      name: 'Italian Roast',
                      price: '₹249',
                      rating: '4.9',
                    ),
                  ),

                  // =====================================
                  // CARAMEL MACCHIATO CARD
                  // =====================================
                  Positioned(
                    left: 206 * scale,
                    top: 625 * scale,
                    width: 160 * scale,
                    height: 120 * scale,
                    child: _CoffeeCard(
                      scale: scale,
                      image:
                          'lib/assets/images/caramel_macchiato.png',
                      name: 'caramel macchiato',
                      price: '₹319',
                      rating: '4.8',
                    ),
                  ),

                  // =====================================
                  // BOTTOM NAVIGATION BACKGROUND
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
                      onTap: () {},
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
                      icon:
                          Icons.shopping_cart_outlined,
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
                      icon:
                          Icons.account_circle_outlined,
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
// CATEGORY CARD
// =======================================================

class _CategoryCard extends StatelessWidget {
  final double scale;
  final IconData icon;
  final String title;

  const _CategoryCard({
    required this.scale,
    required this.icon,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(
          18 * scale,
        ),
      ),
      child: Column(
        children: [
          SizedBox(
            height: 16 * scale,
          ),
          Icon(
            icon,
            size: 32 * scale,
            color: Colors.black,
          ),
          SizedBox(
            height: 6 * scale,
          ),
          Expanded(
            child: Center(
              child: Text(
                title,
                maxLines: 1,
                softWrap: false,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w600,
                  fontSize: 12 * scale,
                  height: 15 / 12,
                  color: Colors.black,
                ),
              ),
            ),
          ),
          SizedBox(
            height: 7 * scale,
          ),
        ],
      ),
    );
  }
}

// =======================================================
// COFFEE CARD
// =======================================================

class _CoffeeCard extends StatelessWidget {
  final double scale;
  final String image;
  final String name;
  final String price;
  final String rating;

  const _CoffeeCard({
    required this.scale,
    required this.image,
    required this.name,
    required this.price,
    required this.rating,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(
          18 * scale,
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            left: 0,
            top: 0,
            width: 160 * scale,
            height: 78 * scale,
            child: ClipRRect(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(
                  18 * scale,
                ),
                topRight: Radius.circular(
                  18 * scale,
                ),
              ),
              child: Image.asset(
                image,
                fit: BoxFit.cover,
              ),
            ),
          ),

          Positioned(
            left: 12 * scale,
            top: 78 * scale,
            width: 138 * scale,
            height: 20 * scale,
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                name,
                maxLines: 1,
                softWrap: false,
                style: TextStyle(
                  fontFamily: 'Cormorant SC',
                  fontWeight: FontWeight.w600,
                  fontSize: 15 * scale,
                  height: 18 / 15,
                  color: const MaterialColor(
                    0xFF2B1B14,
                    {},
                  ),
                ),
              ),
            ),
          ),

          Positioned(
            left: 12 * scale,
            top: 99 * scale,
            width: 50 * scale,
            height: 18 * scale,
            child: Text(
              price,
              maxLines: 1,
              softWrap: false,
              style: TextStyle(
                fontFamily: 'Inter',
                fontWeight: FontWeight.w700,
                fontSize: 14 * scale,
                height: 17 / 14,
                color: const MaterialColor(
                  0xFF2B1B14,
                  {},
                ),
              ),
            ),
          ),

          Positioned(
            right: 43 * scale,
            top: 99 * scale,
            width: 14 * scale,
            height: 14 * scale,
            child: Icon(
              Icons.star_rounded,
              size: 14 * scale,
              color: const MaterialColor(
                0xFFD9B27C,
                {},
              ),
            ),
          ),

          Positioned(
            right: 16 * scale,
            top: 99 * scale,
            width: 25 * scale,
            height: 17 * scale,
            child: Text(
              rating,
              maxLines: 1,
              softWrap: false,
              style: TextStyle(
                fontFamily: 'Inter',
                fontWeight: FontWeight.w500,
                fontSize: 12 * scale,
                height: 15 / 12,
                color: const MaterialColor(
                  0xFF6B5B52,
                  {},
                ),
              ),
            ),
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
                    borderRadius:
                        BorderRadius.circular(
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