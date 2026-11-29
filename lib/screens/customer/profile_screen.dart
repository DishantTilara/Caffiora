import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'home_screen.dart';
import 'menu_screen.dart';
import 'cart_screen.dart';
import 'login_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});
  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  static const MaterialColor _background = MaterialColor(0xFFF3E9D8, {});
  static const MaterialColor _brown = MaterialColor(0xFF3B2418, {});
  static const MaterialColor _borderBrown = MaterialColor(0xFFA58D7A, {});
  static const MaterialColor _black = MaterialColor(0xFF000000, {});
  static const MaterialColor _iconBlack = MaterialColor(0xFF1D1B20, {});
  static const MaterialColor _navBlack = MaterialColor(0xFF2B1B14, {});
  static const MaterialColor _white = MaterialColor(0xFFFFFFFF, {});
  static const MaterialColor _gold = MaterialColor(0xFFFFCC00, {});
  static const MaterialColor _goldDark = MaterialColor(0xFFDABB3F, {});
  static const MaterialColor _profileHighlight = MaterialColor(0xFFD9B27C, {});
  static const MaterialColor _red = MaterialColor(0xFFFF0000, {});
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

  TextStyle _textStyle(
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
          duration: const Duration(milliseconds: 1100),
        ),
      );
  }

  void _openHome() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const HomeScreen()),
    );
  }

  void _openMenu() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const MenuScreen()),
    );
  }

  void _openCart() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const CartScreen()),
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
                    left: 10,
                    top: 46,
                    width: 280,
                    height: 44,
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'CAFFIORA',
                        style: _textStyle(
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
                  _pos(
                    scale,
                    left: 349,
                    top: 49,
                    width: 38,
                    height: 38,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(19 * scale),
                      onTap: () => Navigator.pop(context),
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
                  // PROFILE INFORMATION CARD
                  // ==================================================
                  _pos(
                    scale,
                    left: 13,
                    top: 104,
                    width: 365,
                    height: 163,
                    child: Container(
                      decoration: BoxDecoration(
                        color: _white,
                        borderRadius: BorderRadius.circular(8 * scale),
                      ),
                    ),
                  ),
                  // Profile icon
                  _pos(
                    scale,
                    left: 23,
                    top: 116,
                    width: 52,
                    height: 52,
                    child: Icon(
                      Icons.account_circle,
                      size: 52 * scale,
                      color: _iconBlack,
                    ),
                  ),
                  // Name
                  _pos(
                    scale,
                    left: 88,
                    top: 116,
                    width: 150,
                    height: 35,
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Raj Patel',
                        maxLines: 1,
                        style: _textStyle(
                          scale,
                          family: 'Cormorant Garamond',
                          size: 26,
                          weight: FontWeight.w700,
                          letterSpacing: 2.08,
                        ),
                      ),
                    ),
                  ),
                  // Email
                  _pos(
                    scale,
                    left: 88,
                    top: 146,
                    width: 190,
                    height: 22,
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'rajpatel@gmail.com',
                        maxLines: 1,
                        style: _textStyle(
                          scale,
                          family: 'Cormorant Garamond',
                          size: 18,
                          weight: FontWeight.w500,
                          letterSpacing: 1.44,
                        ),
                      ),
                    ),
                  ),
                  // Phone icon
                  _pos(
                    scale,
                    left: 88,
                    top: 175,
                    width: 22,
                    height: 22,
                    child: Icon(
                      Icons.phone_outlined,
                      size: 19 * scale,
                      color: _black,
                    ),
                  ),
                  // Phone number
                  _pos(
                    scale,
                    left: 118,
                    top: 174,
                    width: 100,
                    height: 23,
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        '9798347684',
                        style: _textStyle(
                          scale,
                          family: 'Ponomar',
                          size: 14,
                          letterSpacing: 1.12,
                        ),
                      ),
                    ),
                  ),
                  // Edit Profile
                  _pos(
                    scale,
                    left: 290,
                    top: 144,
                    width: 80,
                    height: 20,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(8 * scale),
                      onTap: () {
                        _showMessage('Edit Profile will be connected later.');
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: _brown,
                          borderRadius: BorderRadius.circular(8 * scale),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          'Edit Profile',
                          style: _textStyle(
                            scale,
                            family: 'Ponomar',
                            size: 12,
                            color: _white,
                            letterSpacing: 0.96,
                          ),
                        ),
                      ),
                    ),
                  ),
                  // Divider
                  _pos(
                    scale,
                    left: 30,
                    top: 209,
                    width: 330,
                    height: 1,
                    child: Container(color: _background),
                  ),
                  // ==================================================
                  // PROFILE STATS
                  // ==================================================
                  _profileStat(
                    scale,
                    left: 23,
                    icon: Icons.star_border_rounded,
                    title: 'Brew Points',
                    value: '1,248',
                    subtitle: 'Gold Member',
                    goldSubtitle: true,
                  ),
                  _pos(
                    scale,
                    left: 152,
                    top: 218,
                    width: 1,
                    height: 38,
                    child: Container(color: _background),
                  ),
                  _profileStat(
                    scale,
                    left: 160,
                    icon: Icons.shopping_basket_outlined,
                    title: 'Orders',
                    value: '16',
                    subtitle: 'Total Orders',
                  ),
                  _pos(
                    scale,
                    left: 266,
                    top: 218,
                    width: 1,
                    height: 38,
                    child: Container(color: _background),
                  ),
                  _profileStat(
                    scale,
                    left: 270,
                    icon: Icons.favorite_border,
                    title: 'Favorites',
                    value: '6',
                    subtitle: 'Favorite Items',
                  ),
                  // ==================================================
                  // GOLD MEMBER BANNER
                  // ==================================================
                  _pos(
                    scale,
                    left: 13,
                    top: 280,
                    width: 365,
                    height: 55,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(8 * scale),
                      onTap: () {
                        _showMessage(
                          'Gold Member rewards will be connected later.',
                        );
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: _brown,
                          borderRadius: BorderRadius.circular(8 * scale),
                        ),
                      ),
                    ),
                  ),
                  // Crown circle
                  _pos(
                    scale,
                    left: 17,
                    top: 289,
                    width: 38,
                    height: 39,
                    child: Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: _goldDark, width: 1 * scale),
                      ),
                      alignment: Alignment.center,
                      child: Icon(
                        Icons.workspace_premium,
                        size: 27 * scale,
                        color: _gold,
                      ),
                    ),
                  ),
                  _pos(
                    scale,
                    left: 75,
                    top: 284,
                    width: 80,
                    height: 19,
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'You are a',
                        style: _textStyle(
                          scale,
                          family: 'Ponomar',
                          size: 12,
                          color: _white,
                          letterSpacing: 0.96,
                        ),
                      ),
                    ),
                  ),
                  _pos(
                    scale,
                    left: 75,
                    top: 298,
                    width: 130,
                    height: 23,
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Gold Member',
                        style: _textStyle(
                          scale,
                          family: 'Ponomar',
                          size: 14,
                          color: _white,
                          letterSpacing: 1.12,
                        ),
                      ),
                    ),
                  ),
                  _pos(
                    scale,
                    left: 75,
                    top: 314,
                    width: 30,
                    height: 18,
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        '252',
                        style: _textStyle(
                          scale,
                          family: 'Ponomar',
                          size: 11,
                          color: _goldDark,
                          letterSpacing: 0.88,
                        ),
                      ),
                    ),
                  ),
                  _pos(
                    scale,
                    left: 97,
                    top: 314,
                    width: 180,
                    height: 18,
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'points away from platinum',
                        maxLines: 1,
                        style: _textStyle(
                          scale,
                          family: 'Ponomar',
                          size: 11,
                          color: _white,
                          letterSpacing: 0.88,
                        ),
                      ),
                    ),
                  ),
                  _pos(
                    scale,
                    left: 340,
                    top: 292,
                    width: 28,
                    height: 28,
                    child: Icon(
                      Icons.chevron_right,
                      color: _white,
                      size: 28 * scale,
                    ),
                  ),
                  // ==================================================
                  // PROFILE MENU CARD
                  // ==================================================
                  _pos(
                    scale,
                    left: 18,
                    top: 353,
                    width: 354,
                    height: 394,
                    child: Container(
                      decoration: BoxDecoration(
                        color: _white,
                        borderRadius: BorderRadius.circular(10 * scale),
                      ),
                    ),
                  ),
                  _menuRow(
                    scale,
                    top: 353,
                    icon: Icons.shopping_bag_outlined,
                    title: 'My Orders',
                    subtitle: 'View your past and upcoming orders',
                  ),
                  _menuRow(
                    scale,
                    top: 397,
                    icon: Icons.location_on,
                    title: 'Saved Addresses',
                    subtitle: 'Manage your delivery addresses',
                  ),
                  _menuRow(
                    scale,
                    top: 441,
                    icon: Icons.credit_card_outlined,
                    title: 'Payment Methods',
                    subtitle: 'Manage your cards and wallets',
                  ),
                  _menuRow(
                    scale,
                    top: 485,
                    icon: Icons.favorite_border,
                    title: 'Wishlist',
                    subtitle: 'Your favorite coffees and items',
                  ),
                  _menuRow(
                    scale,
                    top: 529,
                    icon: Icons.card_giftcard_outlined,
                    title: 'Brew Rewards',
                    subtitle: 'View points, rewards and offers',
                  ),
                  _menuRow(
                    scale,
                    top: 573,
                    icon: Icons.confirmation_num_outlined,
                    title: 'Coupons & Offers',
                    subtitle: 'View your coupons and exclusive offers',
                  ),
                  _menuRow(
                    scale,
                    top: 617,
                    icon: Icons.headset_mic_outlined,
                    title: 'Help & Support',
                    subtitle: 'Get help and support',
                  ),
                  _menuRow(
                    scale,
                    top: 661,
                    icon: Icons.settings_outlined,
                    title: 'Settings',
                    subtitle: 'Manage your app preferences',
                  ),
                  // Logout
                  _pos(
                    scale,
                    left: 28,
                    top: 705,
                    width: 330,
                    height: 42,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(8 * scale),
                      onTap: () {
                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const LoginScreen(),
                          ),
                          (route) => false,
                        );
                      },
                      child: Row(
                        children: [
                          Container(
                            width: 27 * scale,
                            height: 27 * scale,
                            decoration: BoxDecoration(
                              color: _background,
                              borderRadius: BorderRadius.circular(8 * scale),
                            ),
                            alignment: Alignment.center,
                            child: Icon(
                              Icons.logout,
                              size: 20 * scale,
                              color: _black,
                            ),
                          ),
                          SizedBox(width: 12 * scale),
                          Text(
                            'Logout',
                            style: _textStyle(
                              scale,
                              family: 'Cormorant Garamond',
                              size: 15,
                              weight: FontWeight.w700,
                              color: _red,
                              letterSpacing: 1.2,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  // ==================================================
                  // BOTTOM NAVIGATION
                  // ==================================================
                  _pos(
                    scale,
                    left: 0,
                    top: 764,
                    width: 390,
                    height: 80,
                    child: Container(color: _white),
                  ),
                  _navItem(
                    scale,
                    centerX: 49,
                    icon: Icons.home_outlined,
                    label: 'Home',
                    onTap: _openHome,
                  ),
                  _navItem(
                    scale,
                    centerX: 144,
                    icon: Icons.menu_rounded,
                    label: 'Menu',
                    onTap: _openMenu,
                  ),
                  _navItem(
                    scale,
                    centerX: 232,
                    icon: Icons.shopping_cart_outlined,
                    label: 'Cart',
                    onTap: _openCart,
                  ),
                  _navItem(
                    scale,
                    centerX: 335,
                    icon: Icons.account_circle_outlined,
                    label: 'Profile',
                    active: true,
                    onTap: () {},
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _profileStat(
    double scale, {
    required double left,
    required IconData icon,
    required String title,
    required String value,
    required String subtitle,
    bool goldSubtitle = false,
  }) {
    return _pos(
      scale,
      left: left,
      top: 212,
      width: 100,
      height: 50,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(top: 7 * scale),
            child: Icon(icon, size: 23 * scale, color: _black),
          ),
          SizedBox(width: 6 * scale),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  style: _textStyle(
                    scale,
                    family: 'Cormorant Garamond',
                    size: 14,
                    weight: FontWeight.w700,
                    letterSpacing: 1.12,
                  ),
                ),
                Text(
                  value,
                  style: _textStyle(
                    scale,
                    family: 'Poppins',
                    size: 12,
                    letterSpacing: 0.96,
                  ),
                ),
                Text(
                  subtitle,
                  maxLines: 1,
                  style: _textStyle(
                    scale,
                    family: 'Poppins',
                    size: 7,
                    color: goldSubtitle ? _gold : _black,
                    letterSpacing: 0.56,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _menuRow(
    double scale, {
    required double top,
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return _pos(
      scale,
      left: 28,
      top: top,
      width: 330,
      height: 44,
      child: InkWell(
        onTap: () {
          _showMessage('$title will be connected later.');
        },
        child: Stack(
          children: [
            Positioned(
              left: 0,
              top: 7 * scale,
              width: 27 * scale,
              height: 27 * scale,
              child: Container(
                decoration: BoxDecoration(
                  color: _background,
                  borderRadius: BorderRadius.circular(8 * scale),
                ),
                alignment: Alignment.center,
                child: Icon(icon, size: 20 * scale, color: _black),
              ),
            ),
            Positioned(
              left: 47 * scale,
              top: 0,
              right: 0,
              child: Text(
                title,
                maxLines: 1,
                style: _textStyle(
                  scale,
                  family: 'Cormorant Garamond',
                  size: 15,
                  weight: FontWeight.w700,
                  letterSpacing: 1.2,
                ),
              ),
            ),
            Positioned(
              left: 47 * scale,
              top: 20 * scale,
              right: 0,
              child: Text(
                subtitle,
                maxLines: 1,
                style: _textStyle(
                  scale,
                  family: 'Poppins',
                  size: 10,
                  letterSpacing: 0.8,
                ),
              ),
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              height: 1 * scale,
              child: Container(color: _background),
            ),
          ],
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
      top: 764,
      width: 70,
      height: 80,
      child: InkWell(
        onTap: onTap,
        child: Column(
          children: [
            SizedBox(height: 12 * scale),
            Container(
              width: 24 * scale,
              height: 24 * scale,
              decoration: active
                  ? BoxDecoration(
                      color: _profileHighlight,
                      borderRadius: BorderRadius.circular(2 * scale),
                    )
                  : null,
              alignment: Alignment.center,
              child: Icon(icon, size: 24 * scale, color: _iconBlack),
            ),
            SizedBox(height: 5 * scale),
            Text(
              label,
              style: _textStyle(
                scale,
                family: 'Inter',
                size: 12,
                weight: FontWeight.w500,
                color: _navBlack,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
