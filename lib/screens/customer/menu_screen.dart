import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'home_screen.dart';
import 'product_details_screen.dart';
import 'cart_screen.dart';
import 'profile_screen.dart';
import 'iced_latte_details_screen.dart';

class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}
class _MenuScreenState extends State<MenuScreen> {
  @override
  void initState() {
    super.initState();
    SystemChrome.setEnabledSystemUIMode(
      SystemUiMode.immersiveSticky,
    );
  }

  void _openHome() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => const HomeScreen(),
      ),
    );
  }

  void _showAdded(String product) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('$product added to cart'),
          duration: const Duration(milliseconds: 1200),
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
                  // ==========================================
                  // HEADER
                  // ==========================================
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

                  // CAFFIORA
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

                  // Notification circle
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

                  // Notification icon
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

                  // Notification dot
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

                  // ==========================================
                  // ESPRESSO BAR
                  // ==========================================
                  Positioned(
                    left: 2 * scale,
                    top: 103 * scale,
                    width: 120 * scale,
                    height: 22 * scale,
                    child: _SectionBadge(
                      scale: scale,
                      text: 'Espresso Bar',
                      fontFamily: 'Lora',
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),

                  Positioned(
                    left: 292 * scale,
                    top: 101 * scale,
                    width: 90 * scale,
                    height: 28 * scale,
                    child: _ViewAll(
                      scale: scale,
                      onTap: () {},
                    ),
                  ),

                  // Italian Roast
                  Positioned(
  left: 6 * scale,
  top: 134 * scale,
  width: 180 * scale,
  height: 135 * scale,
  child: _ProductCard(
    scale: scale,
    image:
        'lib/assets/images/italian_roast.png',
    name: 'ITALIAN ROAST',
    price: '₹249',
    rating: '4.9',
    radius: 18,
    nameFontSize: 16,
    onTap: () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) =>
              const ProductDetailsScreen(),
        ),
      );
    },
  ),
),
                  // Caramel Macchiato
                  Positioned(
                    left: 204 * scale,
                    top: 132 * scale,
                    width: 180 * scale,
                    height: 135 * scale,
                    child: _ProductCard(
                      scale: scale,
                      image:
                          'lib/assets/images/caramel_macchiato.png',
                      name: 'CARAMEL MACCHIATO',
                      price: '₹319',
                      rating: '4.8',
                      radius: 18,
                      nameFontSize: 16,
                      onTap: () {
                        // Product Details Screen 10
                        // will be connected later.
                      },
                    ),
                  ),

                  // ==========================================
                  // FEATURED VELVET ESPRESSO
                  // ==========================================
                  Positioned(
                    left: 6 * scale,
                    top: 279 * scale,
                    width: 379 * scale,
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

                  Positioned(
                    left: 6 * scale,
                    top: 279 * scale,
                    width: 145 * scale,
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

                  Positioned(
                    left: 165 * scale,
                    top: 279 * scale,
                    width: 202 * scale,
                    height: 30 * scale,
                    child: Center(
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          'Velvet Espresso',
                          maxLines: 1,
                          style: TextStyle(
                            fontFamily: 'Cormorant Upright',
                            fontWeight: FontWeight.w700,
                            fontSize: 25 * scale,
                            height: 30 / 25,
                            letterSpacing: 2 * scale,
                            color: Colors.black,
                          ),
                        ),
                      ),
                    ),
                  ),

                  Positioned(
                    left: 163 * scale,
                    top: 327 * scale,
                    width: 217 * scale,
                    height: 16 * scale,
                    child: Center(
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          'Rich • Smooth • Premium',
                          maxLines: 1,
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
                  ),

                  Positioned(
                    left: 182 * scale,
                    top: 365 * scale,
                    width: 59 * scale,
                    height: 20 * scale,
                    child: Center(
                      child: Text(
                        '₹279',
                        maxLines: 1,
                        style: TextStyle(
                          fontFamily: 'Lora',
                          fontWeight: FontWeight.w500,
                          fontSize: 16 * scale,
                          height: 20 / 16,
                          letterSpacing: 1.28 * scale,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ),

                  Positioned(
                    left: 269 * scale,
                    top: 362 * scale,
                    width: 96 * scale,
                    height: 23 * scale,
                    child: Material(
                      color: const MaterialColor(
                        0xFF805638,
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
                          _showAdded('Velvet Espresso');
                        },
                        child: Center(
                          child: Text(
                            'Add To Cart',
                            maxLines: 1,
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

                  // ==========================================
                  // BAKERY
                  // ==========================================
                  Positioned(
                    left: 4 * scale,
                    top: 404 * scale,
                    width: 60 * scale,
                    height: 22 * scale,
                    child: _SectionBadge(
                      scale: scale,
                      text: 'Bakery',
                      fontFamily: 'Inter',
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  Positioned(
                    left: 297 * scale,
                    top: 399 * scale,
                    width: 87 * scale,
                    height: 30 * scale,
                    child: _ViewAll(
                      scale: scale,
                      onTap: () {},
                    ),
                  ),

                  Positioned(
                    left: 6 * scale,
                    top: 438 * scale,
                    width: 180 * scale,
                    height: 135 * scale,
                    child: _ProductCard(
                      scale: scale,
                      image:
                          'lib/assets/images/velvet_croissant.png',
                      name: 'VELVET CROISSANT',
                      price: '₹239',
                      rating: '4.9',
                      radius: 16,
                      nameFontSize: 14,
                      onTap: () {},
                    ),
                  ),

                  Positioned(
                    left: 204 * scale,
                    top: 440 * scale,
                    width: 180 * scale,
                    height: 135 * scale,
                    child: _ProductCard(
                      scale: scale,
                      image:
                          'lib/assets/images/stroopwafel_cupcake.png',
                      name: 'STROOPWAFEL CUPCAKE',
                      price: '₹289',
                      rating: '4.7',
                      radius: 16,
                      nameFontSize: 14,
                      onTap: () {},
                    ),
                  ),

                  // ==========================================
                  // COLD BREW
                  // ==========================================
                  Positioned(
                    left: 9 * scale,
                    top: 588 * scale,
                    width: 80 * scale,
                    height: 22 * scale,
                    child: _SectionBadge(
                      scale: scale,
                      text: 'Cold Brew',
                      fontFamily: 'Inter',
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  Positioned(
                    left: 297 * scale,
                    top: 581 * scale,
                    width: 87 * scale,
                    height: 30 * scale,
                    child: _ViewAll(
                      scale: scale,
                      onTap: () {},
                    ),
                  ),

                  Positioned(
                    left: 6 * scale,
                    top: 617 * scale,
                    width: 180 * scale,
                    height: 135 * scale,
                    child: _ProductCard(
                      scale: scale,
                      image:
                          'lib/assets/images/iced_latte.png',
                      name: 'ICED  LATTE',
                      price: '₹249',
                      rating: '4.9',
                      radius: 16,
                      nameFontSize: 14,
                      letterSpacing: 0.84,
onTap: () {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => const IcedLatteDetailsScreen(),
    ),
  );
},                    ),
                  ),

                  Positioned(
                    left: 204 * scale,
                    top: 615 * scale,
                    width: 180 * scale,
                    height: 135 * scale,
                    child: _ProductCard(
                      scale: scale,
                      image:
                          'lib/assets/images/iced_matcha.png',
                      name: 'ICED  MATCHA',
                      price: '₹349',
                      rating: '4.8',
                      radius: 16,
                      nameFontSize: 14,
                      letterSpacing: 0.84,
                      onTap: () {},
                    ),
                  ),

                  // ==========================================
                  // BOTTOM NAVIGATION
                  // ==========================================
                  Positioned(
                    left: 0,
                    top: 764 * scale,
                    width: 390 * scale,
                    height: 80 * scale,
                    child: Container(
                      color: Colors.white,
                    ),
                  ),

                  Positioned(
                    left: 10 * scale,
                    top: 770 * scale,
                    width: 78 * scale,
                    height: 64 * scale,
                    child: _BottomNavItem(
                      scale: scale,
                      icon: Icons.home_outlined,
                      title: 'Home',
                      onTap: _openHome,
                    ),
                  ),

                  Positioned(
                    left: 105 * scale,
                    top: 770 * scale,
                    width: 78 * scale,
                    height: 64 * scale,
                    child: _BottomNavItem(
                      scale: scale,
                      icon: Icons.menu_rounded,
                      title: 'Menu',
                      active: true,
                      onTap: () {},
                    ),
                  ),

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
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => const CartScreen(),
    ),
  );
},
                    ),
                  ),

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

// ==========================================================
// SECTION BADGE
// ==========================================================

class _SectionBadge extends StatelessWidget {
  final double scale;
  final String text;
  final String fontFamily;
  final double fontSize;
  final FontWeight fontWeight;

  const _SectionBadge({
    required this.scale,
    required this.text,
    required this.fontFamily,
    required this.fontSize,
    required this.fontWeight,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: const MaterialColor(
          0xFF452B19,
          {},
        ),
        borderRadius: BorderRadius.circular(
          18 * scale,
        ),
      ),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Text(
          text,
          maxLines: 1,
          style: TextStyle(
            fontFamily: fontFamily,
            fontWeight: fontWeight,
            fontSize: fontSize * scale,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}

// ==========================================================
// VIEW ALL
// ==========================================================

class _ViewAll extends StatelessWidget {
  final double scale;
  final VoidCallback onTap;

  const _ViewAll({
    required this.scale,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Text(
            'View all',
            maxLines: 1,
            style: TextStyle(
              fontFamily: 'PT Sans',
              fontWeight: FontWeight.w400,
              fontSize: 14 * scale,
              height: 18 / 14,
              color: Colors.black,
            ),
          ),
          SizedBox(
            width: 7 * scale,
          ),
          Icon(
            Icons.arrow_forward_rounded,
            size: 14 * scale,
            color: Colors.black,
          ),
        ],
      ),
    );
  }
}

// ==========================================================
// PRODUCT CARD
// ==========================================================

class _ProductCard extends StatelessWidget {
  final double scale;
  final String image;
  final String name;
  final String price;
  final String rating;
  final double radius;
  final double nameFontSize;
  final double letterSpacing;
  final VoidCallback onTap;

  const _ProductCard({
    required this.scale,
    required this.image,
    required this.name,
    required this.price,
    required this.rating,
    required this.radius,
    required this.nameFontSize,
    required this.onTap,
    this.letterSpacing = 0,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(
            radius * scale,
          ),
        ),
        child: Stack(
          children: [
            Positioned(
              left: 0,
              top: 0,
              width: 180 * scale,
              height: 88 * scale,
              child: ClipRRect(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(
                    radius * scale,
                  ),
                  topRight: Radius.circular(
                    radius * scale,
                  ),
                ),
                child: Image.asset(
                  image,
                  fit: BoxFit.cover,
                ),
              ),
            ),

            Positioned(
              left: 7 * scale,
              top: 88 * scale,
              width: 166 * scale,
              height: 20 * scale,
              child: Align(
                alignment: Alignment.centerLeft,
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Text(
                    name,
                    maxLines: 1,
                    softWrap: false,
                    style: TextStyle(
                      fontFamily: 'Cormorant SC',
                      fontWeight: FontWeight.w600,
                      fontSize: nameFontSize * scale,
                      height: 1.1,
                      letterSpacing:
                          letterSpacing * scale,
                      color: const MaterialColor(
                        0xFF2B1B14,
                        {},
                      ),
                    ),
                  ),
                ),
              ),
            ),

            Positioned(
              left: 22 * scale,
              top: 114 * scale,
              height: 18 * scale,
              child: Text(
                price,
                maxLines: 1,
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w700,
                  fontSize: 14 * scale,
                  height: 17 / 14,
                  color: Colors.black,
                ),
              ),
            ),

            Positioned(
              right: 11 * scale,
              top: 115 * scale,
              height: 18 * scale,
              child: Row(
                children: [
                  Icon(
                    Icons.star,
                    size: 12 * scale,
                    color: Colors.black,
                  ),
                  SizedBox(
                    width: 6 * scale,
                  ),
                  Text(
                    rating,
                    maxLines: 1,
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
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ==========================================================
// BOTTOM NAVIGATION ITEM
// ==========================================================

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
                      4 * scale,
                    ),
                    color: const MaterialColor(
                      0xFFD9B27C,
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