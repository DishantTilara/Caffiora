import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'payment_screen.dart';
import 'cart_data.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  final TextEditingController _couponController = TextEditingController();




int get _itemCount {
  return CartData.itemCount;
}


int get _subtotal {
  return CartData.subtotal;
}


int get _currentDiscount {
  if (_itemCount == 0) return 0;
  return CartData.couponDiscount;
}




int get _total {
  final total = _subtotal - _currentDiscount;
  return total < 0 ? 0 : total;
}


void _applyCoupon() {
  String code = _couponController.text.trim().toUpperCase();

  if (code.isEmpty) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Please enter a coupon code'),
      ),
    );
    return;
  }

  if (CartData.items.isEmpty) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Add a product to your cart first'),
      ),
    );
    return;
  }

  if (code == 'WELCOME50') {
    setState(() {
      CartData.couponDiscount = 50;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('WELCOME50 applied! You saved ₹50'),
      ),
    );
  } else {
  setState(() {
    CartData.couponDiscount = 0;
  });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Invalid coupon code'),
      ),
    );
  }
}

  void _proceedToCheckout() {
    if (_itemCount == 0) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(const SnackBar(content: Text('Your cart is empty')));

      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const PaymentScreen()),
    );
  }

  @override
  void initState() {
    super.initState();

    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
  }

  @override
  void dispose() {
    _couponController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    
    final cartItems = CartData.items;

    final CartItem? firstItem =
        cartItems.isNotEmpty ? cartItems[0] : null;

    final CartItem? secondItem =
        cartItems.length > 1 ? cartItems[1] : null;

    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: const MaterialColor(0xFFF3E9D8, {}),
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
                          color: const MaterialColor(0xFFA58D7A, {}),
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
                          color: const MaterialColor(0xFF3B2418, {}),
                        ),
                      ),
                    ),
                  ),

                  // Back
                  Positioned(
                    left: 349 * scale,
                    top: 49 * scale,
                    width: 38 * scale,
                    height: 38 * scale,
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () {
                        Navigator.pop(context);
                      },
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
                            Icons.arrow_back_rounded,
                            size: 18 * scale,
                            color: Colors.black,
                          ),
                        ),
                      ),
                    ),
                  ),

                  // ==========================================
                  // CART HEADING
                  // ==========================================
                  Positioned(
                    left: 11 * scale,
                    top: 109 * scale,
                    width: 180 * scale,
                    height: 21 * scale,
                    child: Text(
                      'My Cart  ( $_itemCount Items )',
                      maxLines: 1,
                      style: TextStyle(
                        fontFamily: 'PT Sans Caption',
                        fontWeight: FontWeight.w400,
                        fontSize: 16 * scale,
                        height: 21 / 16,
                        color: Colors.black,
                      ),
                    ),
                  ),

                  Positioned(
                    left: 11 * scale,
                    top: 130 * scale,
                    width: 190 * scale,
                    height: 16 * scale,
                    child: Text(
                      'Review your items before checkout',
                      maxLines: 1,
                      style: TextStyle(
                        fontFamily: 'Ponomar',
                        fontWeight: FontWeight.w400,
                        fontSize: 10 * scale,
                        height: 16 / 10,
                        letterSpacing: 0.8 * scale,
                        color: Colors.black,
                      ),
                    ),
                  ),

                  // ==========================================
                  // ITALIAN ROAST CARD
                  // ==========================================
                  
                  if (firstItem != null)
                    Positioned(
                      left: 9 * scale,
                      top: 151 * scale,
                      width: 372 * scale,
                      height: 170 * scale,
                      child: _CartProductCard(
                        scale: scale,
                        image: firstItem.image,
                        name: firstItem.name,
                        price: '₹${firstItem.price}',
                        sizeText: firstItem.size,
                        milkText: firstItem.milk,
                        sugarText: firstItem.sugar,
                        quantity: firstItem.quantity,
                        onMinus: () {
                          if (firstItem.quantity > 1) {
                            setState(() {
                              firstItem.quantity--;
                            });
                          }
                        },
                        onPlus: () {
                          setState(() {
                            firstItem.quantity++;
                          });
                        },
                        onDelete: () {
                          setState(() {
                            CartData.removeItem(firstItem);
                          });
                        },
                      ),
                    ),

                  // ==========================================
                  // ICED LATTE CARD
                  // ==========================================
                  
                  if (secondItem != null)
                    Positioned(
                      left: 9 * scale,
                      top: 333 * scale,
                      width: 372 * scale,
                      height: 170 * scale,
                      child: _CartProductCard(
                        scale: scale,
                        image: secondItem.image,
                        name: secondItem.name,
                        price: '₹${secondItem.price}',
                        sizeText: secondItem.size,
                        milkText: secondItem.milk,
                        sugarText: secondItem.sugar,
                        quantity: secondItem.quantity,
                        onMinus: () {
                          if (secondItem.quantity > 1) {
                            setState(() {
                              secondItem.quantity--;
                            });
                          }
                        },
                        onPlus: () {
                          setState(() {
                            secondItem.quantity++;
                          });
                        },
                        onDelete: () {
                          setState(() {
                            CartData.removeItem(secondItem);
                          });
                        },
                      ),
                    ),

                  // ==========================================
                  // COUPON BOX
                  // ==========================================
                  Positioned(
                    left: 8 * scale,
                    top: 514 * scale,
                    width: 372 * scale,
                    height: 50 * scale,
                    child: Container(
                      decoration: BoxDecoration(
                        color: const MaterialColor(0xFFE2CFB4, {}),
                        borderRadius: BorderRadius.circular(8 * scale),
                      ),
                    ),
                  ),

                  Positioned(
                    left: 19 * scale,
                    top: 514 * scale,
                    width: 100 * scale,
                    height: 20 * scale,
                    child: Text(
                      'Coupon Code',
                      style: TextStyle(
                        fontFamily: 'PT Sans',
                        fontWeight: FontWeight.w400,
                        fontSize: 13 * scale,
                        height: 17 / 13,
                        color: const MaterialColor(0xFF563221, {}),
                      ),
                    ),
                  ),

                  // Coupon input
                  Positioned(
                    left: 19 * scale,
                    top: 538 * scale,
                    width: 286 * scale,
                    height: 20 * scale,
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8 * scale),
                      ),
                      child: TextField(
                        controller: _couponController,
                        textAlignVertical: TextAlignVertical.center,
                        style: TextStyle(
                          fontFamily: 'PT Sans',
                          fontWeight: FontWeight.w400,
                          fontSize: 9 * scale,
                          height: 12 / 9,
                          color: Colors.black,
                        ),
                        decoration: InputDecoration(
                          isDense: true,
                          border: InputBorder.none,
                          hintText: 'Enter coupon code',
                          hintStyle: TextStyle(
                            fontFamily: 'PT Sans',
                            fontWeight: FontWeight.w400,
                            fontSize: 9 * scale,
                            letterSpacing: 0.18 * scale,
                            color: Colors.black.withValues(alpha: 0.32),
                          ),
                          contentPadding: EdgeInsets.symmetric(
                            horizontal: 8 * scale,
                            vertical: 4 * scale,
                          ),
                        ),
                      ),
                    ),
                  ),

                  // Apply
                  Positioned(
                    left: 317 * scale,
                    top: 534 * scale,
                    width: 58 * scale,
                    height: 24 * scale,
                    child: Material(
                      color: const MaterialColor(0xFF3B2418, {}),
                      borderRadius: BorderRadius.circular(8 * scale),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(8 * scale),
                        onTap: _applyCoupon,
                        child: Center(
                          child: Text(
                            'Apply',
                            style: TextStyle(
                              fontFamily: 'PT Sans',
                              fontWeight: FontWeight.w400,
                              fontSize: 14 * scale,
                              height: 18 / 14,
                              letterSpacing: 0.28 * scale,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),

                  // ==========================================
                  // ORDER SUMMARY
                  // ==========================================
                  Positioned(
                    left: 9 * scale,
                    top: 583 * scale,
                    width: 372 * scale,
                    height: 157 * scale,
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8 * scale),
                      ),
                    ),
                  ),

                  Positioned(
                    left: 19 * scale,
                    top: 588 * scale,
                    child: Text(
                      'Order Summary',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w500,
                        fontSize: 17 * scale,
                        height: 26 / 17,
                        letterSpacing: 0.34 * scale,
                        color: Colors.black,
                      ),
                    ),
                  ),

                  _summaryLabel(scale: scale, top: 622, text: 'Subtotal'),

                  _summaryPrice(scale: scale, top: 622, text: '₹$_subtotal'),


                  _summaryLabel(
                    scale: scale,
                    top: 680,
                    text: 'Discount',
                    green: true,
                  ),

                  _summaryPrice(
                    scale: scale,
                    top: 680,
                    text: '-₹$_currentDiscount',
                    green: true,
                  ),

                  // Total divider
                  Positioned(
                    left: 26 * scale,
                    top: 707 * scale,
                    width: 338 * scale,
                    height: 1 * scale,
                    child: Container(color: Colors.black),
                  ),

                  Positioned(
                    left: 19 * scale,
                    top: 709 * scale,
                    child: Text(
                      'Total',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w600,
                        fontSize: 19 * scale,
                        height: 28 / 19,
                        letterSpacing: 0.38 * scale,
                        color: Colors.black,
                      ),
                    ),
                  ),

                  Positioned(
                    right: 19 * scale,
                    top: 711 * scale,
                    child: Text(
                      '₹$_total',
                      textAlign: TextAlign.right,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w500,
                        fontSize: 17 * scale,
                        height: 26 / 17,
                        color: Colors.black,
                      ),
                    ),
                  ),

                  // ==========================================
                  // PROCEED TO CHECKOUT
                  // ==========================================
                  Positioned(
                    left: 9 * scale,
                    top: 759 * scale,
                    width: 372 * scale,
                    height: 36 * scale,
                    child: Material(
                      color: const MaterialColor(0xFF3B2418, {}),
                      borderRadius: BorderRadius.circular(8 * scale),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(8 * scale),
                        onTap: _proceedToCheckout,
                        child: Center(
                          child: Text(
                            'Proceed to Checkout',
                            style: TextStyle(
                              fontFamily: 'PT Sans',
                              fontWeight: FontWeight.w400,
                              fontSize: 20 * scale,
                              height: 26 / 20,
                              letterSpacing: 0.4 * scale,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),

                  // ==========================================
                  // BOTTOM TRUST STRIP
                  // ==========================================
                  Positioned(
                    left: 0,
                    top: 804 * scale,
                    width: 390 * scale,
                    height: 40 * scale,
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(8 * scale),
                          topRight: Radius.circular(8 * scale),
                        ),
                      ),
                    ),
                  ),

                  // Secure Payment
                  Positioned(
                    left: 9 * scale,
                    top: 806 * scale,
                    width: 125 * scale,
                    height: 35 * scale,
                    child: _TrustItem(
                      scale: scale,
                      icon: Icons.shield_outlined,
                      title: 'Secure Payment',
                      subtitle: '100% Safe & Secure',
                    ),
                  ),

                  // divider
                  Positioned(
                    left: 138 * scale,
                    top: 811 * scale,
                    width: 1 * scale,
                    height: 20 * scale,
                    child: Container(
                      color: const MaterialColor(0xFFE4CEBD, {}),
                    ),
                  ),

                  // Fast Delivery
                  Positioned(
                    left: 146 * scale,
                    top: 807 * scale,
                    width: 108 * scale,
                    height: 35 * scale,
                    child: _TrustItem(
                      scale: scale,
                      icon: Icons.delivery_dining_outlined,
                      title: 'Fast Delivery',
                      subtitle: '20 - 25 mins',
                    ),
                  ),

                  // divider
                  Positioned(
                    left: 258 * scale,
                    top: 811 * scale,
                    width: 1 * scale,
                    height: 20 * scale,
                    child: Container(
                      color: const MaterialColor(0xFFE4CEBD, {}),
                    ),
                  ),

                  // Premium Quality
                  Positioned(
                    left: 261 * scale,
                    top: 804 * scale,
                    width: 125 * scale,
                    height: 38 * scale,
                    child: _TrustItem(
                      scale: scale,
                      icon: Icons.workspace_premium_outlined,
                      title: 'Premium Quality',
                      subtitle: 'Finest Coffee Beans',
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

  Widget _summaryLabel({
    required double scale,
    required double top,
    required String text,
    bool green = false,
  }) {
    return Positioned(
      left: 19 * scale,
      top: top * scale,
      child: Text(
        text,
        style: TextStyle(
          fontFamily: 'Poppins',
          fontWeight: FontWeight.w300,
          fontSize: 14 * scale,
          height: 21 / 14,
          letterSpacing: 0.28 * scale,
          color: green ? const MaterialColor(0xFF34C759, {}) : Colors.black,
        ),
      ),
    );
  }

  Widget _summaryPrice({
    required double scale,
    required double top,
    required String text,
    bool green = false,
  }) {
    return Positioned(
      right: 20 * scale,
      top: top * scale,
      child: Text(
        text,
        textAlign: TextAlign.right,
        style: TextStyle(
          fontFamily: 'Poppins',
          fontWeight: FontWeight.w400,
          fontSize: 14 * scale,
          height: 21 / 14,
          color: green ? const MaterialColor(0xFF34C759, {}) : Colors.black,
        ),
      ),
    );
  }
}

// ==========================================================
// CART PRODUCT CARD
// ==========================================================

class _CartProductCard extends StatelessWidget {
  final double scale;
  final String image;
  final String name;
  final String price;
  final String sizeText;
  final String milkText;
  final String sugarText;
  final int quantity;

  final VoidCallback onMinus;
  final VoidCallback onPlus;
  final VoidCallback onDelete;

  const _CartProductCard({
    required this.scale,
    required this.image,
    required this.name,
    required this.price,
    required this.sizeText,
    required this.milkText,
    required this.sugarText,
    required this.quantity,
    required this.onMinus,
    required this.onPlus,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8 * scale),
      ),
      child: Stack(
        children: [
          // Product image
          Positioned(
            left: 10 * scale,
            top: 11 * scale,
            width: 150 * scale,
            height: 130 * scale,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14 * scale),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.08),
                    offset: Offset(0, 8 * scale),
                    blurRadius: 15 * scale,
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(14 * scale),
                child: Image.asset(image, fit: BoxFit.cover),
              ),
            ),
          ),

          // Name
          Positioned(
            left: 175 * scale,
            top: 13 * scale,
            width: 130 * scale,
            height: 27 * scale,
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Text(
                name,
                maxLines: 1,
                style: TextStyle(
                  fontFamily: 'Cormorant Garamond',
                  fontWeight: FontWeight.w700,
                  fontSize: 20 * scale,
                  height: 24 / 20,
                  color: const MaterialColor(0xFF2B1B14, {}),
                ),
              ),
            ),
          ),

          // Price
          Positioned(
            right: 11 * scale,
            top: 18 * scale,
            child: Text(
              price,
              style: TextStyle(
                fontFamily: 'Inter',
                fontWeight: FontWeight.w600,
                fontSize: 13 * scale,
                height: 16 / 13,
                color: Colors.black,
              ),
            ),
          ),

          // Size
          Positioned(
            left: 174 * scale,
            top: 52 * scale,
            child: _ProductInfoRow(
              scale: scale,
              icon: Icons.local_cafe_outlined,
              text: 'Size:  $sizeText',
            ),
          ),

          // Milk
          Positioned(
            left: 174 * scale,
            top: 78 * scale,
            child: _ProductInfoRow(
              scale: scale,
              icon: Icons.local_drink_outlined,
              text: 'Milk:  $milkText',
            ),
          ),

          // Sugar
          Positioned(
            left: 174 * scale,
            top: 102 * scale,
            child: _ProductInfoRow(
              scale: scale,
              icon: Icons.grain,
              text: 'Sugar:  $sugarText',
            ),
          ),

          // Divider
          Positioned(
            left: 175 * scale,
            top: 141 * scale,
            width: 186 * scale,
            height: 1 * scale,
            child: Container(color: const MaterialColor(0xFFE4CEBD, {})),
          ),

          // Quantity
          Positioned(
            left: 178 * scale,
            top: 150 * scale,
            width: 54 * scale,
            height: 12 * scale,
            child: Container(
              decoration: BoxDecoration(
                border: Border.all(
                  color: const MaterialColor(0xFFE4CEBD, {}),
                  width: 0.5 * scale,
                ),
                borderRadius: BorderRadius.circular(3 * scale),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: onMinus,
                      child: Center(
                        child: Text(
                          '−',
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 9 * scale,
                            color: const MaterialColor(0xFFA58D7A, {}),
                          ),
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Center(
                      child: Text(
                        '$quantity',
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.w400,
                          fontSize: 8 * scale,
                          height: 10 / 8,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: onPlus,
                      child: Center(
                        child: Text(
                          '+',
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 10 * scale,
                            color: const MaterialColor(0xFFA58D7A, {}),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Delete
          Positioned(
            right: 8 * scale,
            top: 147 * scale,
            width: 20 * scale,
            height: 20 * scale,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: onDelete,
              child: Icon(
                Icons.delete_outline,
                size: 14 * scale,
                color: Colors.black,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ==========================================================
// PRODUCT INFO ROW
// ==========================================================

class _ProductInfoRow extends StatelessWidget {
  final double scale;
  final IconData icon;
  final String text;

  const _ProductInfoRow({
    required this.scale,
    required this.icon,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 18 * scale,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: 20 * scale,
            child: Icon(icon, size: 14 * scale, color: Colors.black),
          ),
          SizedBox(width: 5 * scale),
          Text(
            text,
            style: TextStyle(
              fontFamily: 'Inter',
              fontWeight: FontWeight.w400,
              fontSize: 11 * scale,
              height: 13 / 11,
              color: Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}

// ==========================================================
// TRUST ITEM
// ==========================================================

class _TrustItem extends StatelessWidget {
  final double scale;
  final IconData icon;
  final String title;
  final String subtitle;

  const _TrustItem({
    required this.scale,
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(
          width: 27 * scale,
          child: Icon(icon, size: 22 * scale, color: Colors.black),
        ),
        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                maxLines: 1,
                style: TextStyle(
                  fontFamily: 'PT Sans',
                  fontWeight: FontWeight.w700,
                  fontSize: 12 * scale,
                  height: 16 / 12,
                  letterSpacing: 0.24 * scale,
                  color: Colors.black,
                ),
              ),
              Text(
                subtitle,
                maxLines: 1,
                style: TextStyle(
                  fontFamily: 'PT Sans',
                  fontWeight: FontWeight.w400,
                  fontSize: 9 * scale,
                  height: 12 / 9,
                  letterSpacing: 0.18 * scale,
                  color: Colors.black,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
