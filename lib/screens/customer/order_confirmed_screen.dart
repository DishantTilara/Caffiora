import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'home_screen.dart';
import 'menu_screen.dart';
import 'cart_screen.dart';
import 'profile_screen.dart';

class OrderConfirmedScreen extends StatefulWidget {
  const OrderConfirmedScreen({super.key});

  @override
  State<OrderConfirmedScreen> createState() => _OrderConfirmedScreenState();
}

class _OrderConfirmedScreenState extends State<OrderConfirmedScreen> {
  static const MaterialColor _background = MaterialColor(0xFFF3E9D8, {});

  static const MaterialColor _brown = MaterialColor(0xFF3B2418, {});

  static const MaterialColor _borderBrown = MaterialColor(0xFFA58D7A, {});

  static const MaterialColor _green = MaterialColor(0xFF34C759, {});

  static const MaterialColor _black = MaterialColor(0xFF000000, {});

  static const MaterialColor _navBlack = MaterialColor(0xFF2B1B14, {});

  static const MaterialColor _iconBlack = MaterialColor(0xFF1E1E1E, {});

  static const MaterialColor _white = MaterialColor(0xFFFFFFFF, {});

  static const MaterialColor _cartHighlight = MaterialColor(0xFFD9B27C, {});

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
  }) {
    return TextStyle(
      fontFamily: family,
      fontSize: size * scale,
      fontWeight: weight,
      color: color,
      letterSpacing: letterSpacing * scale,
      height: 1,
    );
  }

  void _openHome() {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => const HomeScreen()),
      (route) => false,
    );
  }

  void _openMenu() {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => const MenuScreen()),
      (route) => false,
    );
  }

  void _openCart() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const CartScreen()),
    );
  }

  void _openProfile() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const ProfileScreen()),
    );
  }

  void _openRewards() {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(
          content: Text('Brew Rewards will be connected later.'),
          duration: Duration(milliseconds: 1200),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);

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
                    left: 17,
                    top: 46,
                    width: 250,
                    height: 44,
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'CAFFIORA',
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

                  // Back button
                  _pos(
                    scale,
                    left: 349,
                    top: 49,
                    width: 38,
                    height: 38,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(19 * scale),
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: _black, width: 1 * scale),
                        ),
                        alignment: Alignment.center,
                        child: Icon(
                          Icons.arrow_back,
                          size: 20 * scale,
                          color: _black,
                        ),
                      ),
                    ),
                  ),

                  // ==================================================
                  // ORDER CONFIRMED TITLE
                  // ==================================================
                  _pos(
                    scale,
                    left: 9,
                    top: 134,
                    width: 372,
                    height: 30,
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Order Confirmed Successfully',
                        maxLines: 1,
                        overflow: TextOverflow.visible,
                        style: _style(
                          scale,
                          family: 'Poppins',
                          size: 18,
                          weight: FontWeight.w600,
                          color: _black,
                          letterSpacing: 1.44,
                        ),
                      ),
                    ),
                  ),

                  // ==================================================
                  // WHITE CONFIRMATION CARD
                  // ==================================================
                  _pos(
                    scale,
                    left: 9,
                    top: 192,
                    width: 372,
                    height: 564,
                    child: Container(
                      decoration: BoxDecoration(
                        color: _white,
                        borderRadius: BorderRadius.circular(8 * scale),
                      ),
                    ),
                  ),

                  // ==================================================
                  // THANK YOU
                  // ==================================================
                  _pos(
                    scale,
                    left: 126,
                    top: 209,
                    width: 138,
                    height: 102,
                    child: Center(
                      child: Text(
                        'THANK\nYOU',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 34 * scale,
                          fontWeight: FontWeight.w600,
                          height: 1.5,
                          letterSpacing: 2.72 * scale,
                          color: _green,
                        ),
                      ),
                    ),
                  ),

                  // ==================================================
                  // THANK-YOU MESSAGE
                  // ==================================================
                  _pos(
                    scale,
                    left: 17,
                    top: 389,
                    width: 356,
                    height: 189,
                    child: Center(
                      child: Text(
                        'Thank you for choosing\n\n'
                        'CAFFIORA.\n\n'
                        'Every cup is crafted with care,\n\n'
                        'and we’re delighted to serve you.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 18 * scale,
                          fontWeight: FontWeight.w700,
                          height: 1.5,
                          letterSpacing: 1.44 * scale,
                          color: _black,
                        ),
                      ),
                    ),
                  ),

                  // ==================================================
                  // YOUR BREW REWARDS BUTTON
                  // ==================================================
                  _pos(
                    scale,
                    left: 32,
                    top: 675,
                    width: 326,
                    height: 36,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(8 * scale),
                      onTap: _openRewards,
                      child: Container(
                        decoration: BoxDecoration(
                          color: _brown,
                          borderRadius: BorderRadius.circular(8 * scale),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          'Your Brew Rewards',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 18 * scale,
                            fontWeight: FontWeight.w700,
                            height: 1,
                            letterSpacing: 1.44 * scale,
                            color: _white,
                          ),
                        ),
                      ),
                    ),
                  ),

                  // ==================================================
                  // BOTTOM NAVIGATION BACKGROUND
                  // ==================================================
                  _pos(
                    scale,
                    left: 0,
                    top: 764,
                    width: 390,
                    height: 80,
                    child: Container(color: _white),
                  ),

                  // ==================================================
                  // HOME
                  // ==================================================
                  _bottomNavItem(
                    scale,
                    left: 12,
                    iconLeft: 25,
                    labelLeft: 21,
                    width: 60,
                    icon: Icons.home_outlined,
                    label: 'Home',
                    onTap: _openHome,
                  ),

                  // ==================================================
                  // MENU
                  // ==================================================
                  _bottomNavItem(
                    scale,
                    left: 105,
                    iconLeft: 24,
                    labelLeft: 19,
                    width: 60,
                    icon: Icons.menu,
                    label: 'Menu',
                    onTap: _openMenu,
                  ),

                  // ==================================================
                  // CART — ACTIVE
                  // ==================================================
                  _bottomNavItem(
                    scale,
                    left: 205,
                    iconLeft: 26,
                    labelLeft: 26,
                    width: 60,
                    icon: Icons.shopping_cart_outlined,
                    label: 'Cart',
                    active: true,
                    onTap: _openCart,
                  ),

                  // ==================================================
                  // PROFILE
                  // ==================================================
                  _bottomNavItem(
                    scale,
                    left: 296,
                    iconLeft: 27,
                    labelLeft: 20,
                    width: 70,
                    icon: Icons.account_circle_outlined,
                    label: 'Profile',
                    onTap: _openProfile,
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _bottomNavItem(
    double scale, {
    required double left,
    required double iconLeft,
    required double labelLeft,
    required double width,
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    bool active = false,
  }) {
    return _pos(
      scale,
      left: left,
      top: 764,
      width: width,
      height: 80,
      child: InkWell(
        onTap: onTap,
        child: Stack(
          children: [
            Positioned(
              left: iconLeft * scale,
              top: 14 * scale,
              width: 24 * scale,
              height: 24 * scale,
              child: Container(
                decoration: active
                    ? BoxDecoration(
                        color: _cartHighlight,
                        borderRadius: BorderRadius.circular(3 * scale),
                      )
                    : null,
                alignment: Alignment.center,
                child: Icon(icon, size: 24 * scale, color: _iconBlack),
              ),
            ),
            Positioned(
              left: labelLeft * scale,
              top: 43 * scale,
              child: Text(
                label,
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 12 * scale,
                  fontWeight: FontWeight.w500,
                  height: 1.25,
                  color: _navBlack,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
