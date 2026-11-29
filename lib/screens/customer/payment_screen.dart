import 'package:flutter/material.dart';

import 'package:flutter/services.dart';

import 'order_confirmed_screen.dart';
import 'cart_data.dart';

class PaymentScreen extends StatefulWidget {

  const PaymentScreen({super.key});



  @override

  State<PaymentScreen> createState() => _PaymentScreenState();

}



class _PaymentScreenState extends State<PaymentScreen> {

  String _selectedAddress = 'Home';

  String _selectedDelivery = 'Standard';




int get _subtotal {
  return CartData.subtotal;
}

int get _discount {
  if (CartData.items.isEmpty) return 0;
  return CartData.couponDiscount;
}


  static const MaterialColor _background =

      MaterialColor(0xFFF3E9D8, {});

  static const MaterialColor _brown =

      MaterialColor(0xFF3B2418, {});

  static const MaterialColor _borderBrown =

      MaterialColor(0xFFA58D7A, {});

  static const MaterialColor _stepBrown =

      MaterialColor(0xFF6B5B52, {});

  static const MaterialColor _lightBorder =

      MaterialColor(0xFFE4CEBD, {});

  static const MaterialColor _green =

      MaterialColor(0xFF34C759, {});



  static const MaterialColor _stepBrown40 =

      MaterialColor(0x666B5B52, {});

  static const MaterialColor _background40 =

      MaterialColor(0x66F3E9D8, {});

  static const MaterialColor _white80 =

      MaterialColor(0xCCFFFFFF, {});

  static const MaterialColor _black70 =

      MaterialColor(0xB3000000, {});



  int get _deliveryFee =>

      _selectedDelivery == 'Express' ? 80 : 60;



  int get _total => _subtotal + _deliveryFee - _discount;



  TextStyle _textStyle(

    double scale,

    String family,

    double size, {

    FontWeight weight = FontWeight.w400,

    dynamic color = Colors.black,

    double letterSpacing = 0,

  }) {

    return TextStyle(

      fontFamily: family,

      fontSize: size * scale,

      fontWeight: weight,

      color: color,

      letterSpacing: letterSpacing * scale,

    );

  }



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



  Widget _radio(double scale, bool selected) {

    return Container(

      width: 18 * scale,

      height: 18 * scale,

      decoration: BoxDecoration(

        shape: BoxShape.circle,

        border: Border.all(

          color: _lightBorder,

          width: 1 * scale,

        ),

      ),

      alignment: Alignment.center,

      child: selected

          ? Container(

              width: 10 * scale,

              height: 10 * scale,

              decoration: const BoxDecoration(

                shape: BoxShape.circle,

                color: _brown,

              ),

            )

          : null,

    );

  }



  Widget _divider(

    double scale, {

    required double left,

    required double top,

    required double width,

    dynamic color = _background,

  }) {

    return _pos(

      scale,

      left: left,

      top: top,

      width: width,

      height: 1,

      child: Container(color: color),

    );

  }



  @override

  Widget build(BuildContext context) {

    SystemChrome.setEnabledSystemUIMode(

      SystemUiMode.immersiveSticky,

    );



    return Scaffold(

      backgroundColor: _background,

      body: Center(

        child: AspectRatio(

          aspectRatio: 390 / 844,

          child: LayoutBuilder(

            builder: (context, constraints) {

              final scale = constraints.maxWidth / 390;



              return Stack(

                children: [

                  // =====================================================

                  // HEADER

                  // =====================================================



                  _pos(

                    scale,

                    left: 0,

                    top: 43,

                    width: 390,

                    height: 50,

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

                        style: _textStyle(

                          scale,

                          'Cormorant Garamond',

                          34,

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

                      borderRadius:

                          BorderRadius.circular(19 * scale),

                      onTap: () => Navigator.pop(context),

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

                          Icons.arrow_back,

                          size: 20 * scale,

                          color: Colors.black,

                        ),

                      ),

                    ),

                  ),



                  // =====================================================

                  // CHECKOUT TITLE

                  // =====================================================



                  _pos(

                    scale,

                    left: 11,

                    top: 109,

                    width: 100,

                    height: 21,

                    child: Text(

                      'Checkout',

                      style: _textStyle(

                        scale,

                        'PT Sans Caption',

                        16,

                      ),

                    ),

                  ),



                  _pos(

                    scale,

                    left: 11,

                    top: 130,

                    width: 220,

                    height: 16,

                    child: Text(

                      'Almost there! Complete Your Order',

                      style: _textStyle(

                        scale,

                        'Ponomar',

                        10,

                        letterSpacing: 0.8,

                      ),

                    ),

                  ),



                  // =====================================================

                  // CHECKOUT PROGRESS

                  // =====================================================



                  _progress(scale),



                  // =====================================================

                  // DELIVERY ADDRESS

                  // =====================================================



                  _addressSection(scale),



                  // =====================================================

                  // DELIVERY OPTIONS

                  // =====================================================



                  _deliverySection(scale),



                  // =====================================================

                  // PAYMENT

                  // =====================================================



                  _paymentSection(scale),



                  // =====================================================

                  // ORDER SUMMARY

                  // =====================================================



                  _orderSummary(scale),



                  // =====================================================

                  // PROCEED BUTTON

                  // =====================================================



                  _checkoutButton(scale),

                ],

              );

            },

          ),

        ),

      ),

    );

  }



  // ===============================================================

  // PROGRESS

  // ===============================================================



  Widget _progress(double scale) {

    return Stack(

      children: [

        _divider(

          scale,

          left: 45,

          top: 163,

          width: 80,

          color: _stepBrown,

        ),

        _divider(

          scale,

          left: 162,

          top: 163,

          width: 80,

          color: _stepBrown,

        ),

        _divider(

          scale,

          left: 278,

          top: 163,

          width: 80,

          color: _stepBrown,

        ),



        _progressCircle(

          scale,

          left: 16,

          icon: Icons.shopping_cart_outlined,

          filled: false,

        ),

        _progressCircle(

          scale,

          left: 132,

          icon: Icons.location_on,

          filled: true,

        ),

        _progressCircle(

          scale,

          left: 248,

          icon: Icons.payment_outlined,

          filled: true,

        ),

        _progressCircle(

          scale,

          left: 361,

          icon: Icons.bookmark_border,

          filled: false,

        ),



        _progressLabel(

          scale,

          left: 7,

          width: 40,

          text: 'cart',

        ),

        _progressLabel(

          scale,

          left: 112,

          width: 62,

          text: 'location',

        ),

        _progressLabel(

          scale,

          left: 226,

          width: 66,

          text: 'payment',

        ),

        _progressLabel(

          scale,

          left: 347,

          width: 43,

          text: 'review',

        ),

      ],

    );

  }



  Widget _progressCircle(

    double scale, {

    required double left,

    required IconData icon,

    required bool filled,

  }) {

    return _pos(

      scale,

      left: left,

      top: 152,

      width: 22,

      height: 22,

      child: Container(

        decoration: BoxDecoration(

          shape: BoxShape.circle,

          color: filled ? _stepBrown40 : Colors.white,

          border: Border.all(

            color: _stepBrown,

            width: 1 * scale,

          ),

        ),

        alignment: Alignment.center,

        child: Icon(

          icon,

          size: 13 * scale,

          color: Colors.black,

        ),

      ),

    );

  }



  Widget _progressLabel(

    double scale, {

    required double left,

    required double width,

    required String text,

  }) {

    return _pos(

      scale,

      left: left,

      top: 174,

      width: width,

      height: 14,

      child: Center(

        child: Text(

          text,

          style: _textStyle(

            scale,

            'Ponomar',

            10,

            letterSpacing: 0.4,

          ),

        ),

      ),

    );

  }



  // ===============================================================

  // ADDRESS SECTION

  // ===============================================================



  Widget _addressSection(double scale) {

    return Stack(

      children: [

        _pos(

          scale,

          left: 9,

          top: 190,

          width: 372,

          height: 220,

          child: Container(

            decoration: BoxDecoration(

              color: Colors.white,

              borderRadius:

                  BorderRadius.circular(8 * scale),

            ),

          ),

        ),



        _pos(

          scale,

          left: 17,

          top: 193,

          width: 160,

          height: 21,

          child: Text(

            'Delivery Address',

            style: _textStyle(

              scale,

              'PT Sans Caption',

              16,

            ),

          ),

        ),



        // Main location icon

        _pos(

          scale,

          left: 21,

          top: 236,

          width: 48,

          height: 47,

          child: Container(

            decoration: BoxDecoration(

              color: _background,

              borderRadius:

                  BorderRadius.circular(8 * scale),

            ),

            alignment: Alignment.center,

            child: Icon(

              Icons.location_on,

              size: 30 * scale,

              color: Colors.black,

            ),

          ),

        ),



        // Customer name

        _pos(

          scale,

          left: 92,

          top: 224,

          width: 120,

          height: 24,

          child: Text(

            'Raj Patel',

            style: _textStyle(

              scale,

              'Poppins',

              16,

              weight: FontWeight.w500,

            ),

          ),

        ),



        _pos(

          scale,

          left: 92,

          top: 249,

          width: 170,

          height: 14,

          child: Text(

            'Raj, Silver Stone St: 2,',

            style: _textStyle(

              scale,

              'Ponomar',

              9,

              letterSpacing: 0.45,

            ),

          ),

        ),



        _pos(

          scale,

          left: 92,

          top: 262,

          width: 180,

          height: 14,

          child: Text(

            'Nana Mova Road, Rajkot',

            style: _textStyle(

              scale,

              'Ponomar',

              9,

              letterSpacing: 0.45,

            ),

          ),

        ),



        _pos(

          scale,

          left: 92,

          top: 273,

          width: 80,

          height: 14,

          child: Text(

            '360004',

            style: _textStyle(

              scale,

              'Ponomar',

              9,

              letterSpacing: 0.45,

            ),

          ),

        ),



        _pos(

          scale,

          left: 92,

          top: 287,

          width: 130,

          height: 16,

          child: Row(

            children: [

              Icon(

                Icons.call_outlined,

                size: 12 * scale,

                color: Colors.black,

              ),

              SizedBox(width: 5 * scale),

              Text(

                '9798347684',

                style: _textStyle(

                  scale,

                  'Ponomar',

                  9,

                  letterSpacing: 0.35,

                ),

              ),

            ],

          ),

        ),



        // Change button

        _pos(

          scale,

          left: 318,

          top: 255,

          width: 58,

          height: 20,

          child: InkWell(

            borderRadius:

                BorderRadius.circular(8 * scale),

            onTap: () {

              ScaffoldMessenger.of(context).showSnackBar(

                const SnackBar(

                  content: Text(

                    'Address editing will be connected later.',

                  ),

                  duration: Duration(seconds: 1),

                ),

              );

            },

            child: Container(

              decoration: BoxDecoration(

                color: _background,

                borderRadius:

                    BorderRadius.circular(8 * scale),

              ),

              alignment: Alignment.center,

              child: Text(

                'Change',

                style: _textStyle(

                  scale,

                  'Cormorant Garamond',

                  12,

                  weight: FontWeight.w600,

                  color: _brown,

                  letterSpacing: 0.5,

                ),

              ),

            ),

          ),

        ),



        _divider(

          scale,

          left: 16,

          top: 313,

          width: 358,

        ),



        // Home

        _addressOption(

          scale,

          top: 314,

          title: 'Home',

          subtitle: 'Delivery to home',

          icon: Icons.home_outlined,

          value: 'Home',

        ),



        _divider(

          scale,

          left: 16,

          top: 345,

          width: 358,

        ),



        // Work

        _addressOption(

          scale,

          top: 347,

          title: 'Work',

          subtitle: 'Delivery to work',

          icon: Icons.work_outline,

          value: 'Work',

        ),



        _divider(

          scale,

          left: 16,

          top: 379,

          width: 358,

        ),



        // Add New Address

        _pos(

          scale,

          left: 21,

          top: 380,

          width: 350,

          height: 29,

          child: InkWell(

            onTap: () {

              ScaffoldMessenger.of(context).showSnackBar(

                const SnackBar(

                  content: Text(

                    'Add New Address will be connected later.',

                  ),

                  duration: Duration(seconds: 1),

                ),

              );

            },

            child: Row(

              children: [

                Text(

                  'Add New Address',

                  style: _textStyle(

                    scale,

                    'PT Sans Caption',

                    12,

                    weight: FontWeight.w700,

                    color: _brown,

                  ),

                ),

                const Spacer(),

                Text(

                  '+',

                  style: _textStyle(

                    scale,

                    'Inter',

                    24,

                    color: _borderBrown,

                  ),

                ),

                SizedBox(width: 17 * scale),

              ],

            ),

          ),

        ),

      ],

    );

  }



  Widget _addressOption(

    double scale, {

    required double top,

    required String title,

    required String subtitle,

    required IconData icon,

    required String value,

  }) {

    final selected = _selectedAddress == value;



    return _pos(

      scale,

      left: 20,

      top: top,

      width: 350,

      height: 31,

      child: InkWell(

        onTap: () {

          setState(() {

            _selectedAddress = value;

          });

        },

        child: Row(

          children: [

            SizedBox(width: 2 * scale),



            Icon(

              icon,

              size: 20 * scale,

              color: Colors.black,

            ),



            SizedBox(width: 17 * scale),



            Expanded(

              child: Column(

                mainAxisAlignment:

                    MainAxisAlignment.center,

                crossAxisAlignment:

                    CrossAxisAlignment.start,

                children: [

                  Text(

                    title,

                    style: _textStyle(

                      scale,

                      'PT Sans Caption',

                      12,

                    ),

                  ),

                  Text(

                    subtitle,

                    style: _textStyle(

                      scale,

                      'Ponomar',

                      8,

                      letterSpacing: 0.25,

                    ),

                  ),

                ],

              ),

            ),



            _radio(scale, selected),



            SizedBox(width: 16 * scale),

          ],

        ),

      ),

    );

  }



  // ===============================================================

  // DELIVERY SECTION

  // ===============================================================



  Widget _deliverySection(double scale) {

    return Stack(

      children: [

        _pos(

          scale,

          left: 9,

          top: 426,

          width: 372,

          height: 100,

          child: Container(

            decoration: BoxDecoration(

              color: Colors.white,

              borderRadius:

                  BorderRadius.circular(8 * scale),

            ),

          ),

        ),



        _pos(

          scale,

          left: 16,

          top: 427,

          width: 160,

          height: 21,

          child: Text(

            'Delivery Options',

            style: _textStyle(

              scale,

              'PT Sans Caption',

              16,

            ),

          ),

        ),



        _deliveryOption(

          scale,

          top: 454,

          title: 'Standard Delivery',

          subtitle: '20 - 25 mins',

          price: '₹60',

          icon: Icons.pedal_bike_outlined,

          value: 'Standard',

        ),



        _deliveryOption(

          scale,

          top: 491,

          title: 'Express Delivery',

          subtitle: '10 - 15 mins',

          price: '₹80',

          icon: Icons.delivery_dining_outlined,

          value: 'Express',

        ),

      ],

    );

  }



  Widget _deliveryOption(

    double scale, {

    required double top,

    required String title,

    required String subtitle,

    required String price,

    required IconData icon,

    required String value,

  }) {

    final selected = _selectedDelivery == value;



    return _pos(

      scale,

      left: 20,

      top: top,

      width: 350,

      height: 32,

      child: InkWell(

        borderRadius:

            BorderRadius.circular(8 * scale),

        onTap: () {

          setState(() {

            _selectedDelivery = value;

          });

        },

        child: Container(

          decoration: BoxDecoration(

            color:

                selected ? _background40 : Colors.white,

            border: Border.all(

              color: _lightBorder,

              width: 1 * scale,

            ),

            borderRadius:

                BorderRadius.circular(8 * scale),

          ),

          child: Row(

            children: [

              SizedBox(width: 6 * scale),



              Container(

                width: 26 * scale,

                height: 23 * scale,

                decoration: BoxDecoration(

                  color: _background,

                  border: Border.all(

                    color: _black70,

                    width: 0.2 * scale,

                  ),

                  borderRadius:

                      BorderRadius.circular(8 * scale),

                ),

                alignment: Alignment.center,

                child: Icon(

                  icon,

                  size: 20 * scale,

                  color: Colors.black,

                ),

              ),



              SizedBox(width: 12 * scale),



              Expanded(

                child: Column(

                  mainAxisAlignment:

                      MainAxisAlignment.center,

                  crossAxisAlignment:

                      CrossAxisAlignment.start,

                  children: [

                    Text(

                      title,

                      style: _textStyle(

                        scale,

                        'PT Sans Caption',

                        11,

                      ),

                    ),

                    Text(

                      subtitle,

                      style: _textStyle(

                        scale,

                        'Ponomar',

                        7,

                        letterSpacing: 0.25,

                      ),

                    ),

                  ],

                ),

              ),



              Text(

                price,

                style: _textStyle(

                  scale,

                  'Poppins',

                  12,

                ),

              ),



              SizedBox(width: 12 * scale),



              _radio(scale, selected),



              SizedBox(width: 14 * scale),

            ],

          ),

        ),

      ),

    );

  }



  // ===============================================================

  // PAYMENT SECTION

  // ===============================================================



  Widget _paymentSection(double scale) {

    return Stack(

      children: [

        _pos(

          scale,

          left: 9,

          top: 542,

          width: 372,

          height: 70,

          child: Container(

            decoration: BoxDecoration(

              color: Colors.white,

              borderRadius:

                  BorderRadius.circular(8 * scale),

            ),

          ),

        ),



        _pos(

          scale,

          left: 18,

          top: 545,

          width: 170,

          height: 21,

          child: Text(

            'Payment Methods',

            style: _textStyle(

              scale,

              'PT Sans Caption',

              16,

            ),

          ),

        ),



        _pos(

          scale,

          left: 20,

          top: 569,

          width: 350,

          height: 34,

          child: Container(

            decoration: BoxDecoration(

              color: _background40,

              border: Border.all(

                color: _lightBorder,

                width: 1 * scale,

              ),

              borderRadius:

                  BorderRadius.circular(8 * scale),

            ),

            child: Row(

              children: [

                SizedBox(width: 12 * scale),



                Text(

                  'Cash On Delivery',

                  style: _textStyle(

                    scale,

                    'Poppins',

                    16,

                    weight: FontWeight.w500,

                    color: _brown,

                    letterSpacing: 0.4,

                  ),

                ),



                SizedBox(width: 8 * scale),



                Icon(

                  Icons.account_balance_wallet_outlined,

                  size: 18 * scale,

                  color: Colors.black,

                ),



                const Spacer(),



                _radio(scale, true),



                SizedBox(width: 14 * scale),

              ],

            ),

          ),

        ),

      ],

    );

  }



  // ===============================================================

  // ORDER SUMMARY

  // ===============================================================



  Widget _orderSummary(double scale) {

    return Stack(

      children: [

        _pos(

          scale,

          left: 9,

          top: 628,

          width: 372,

          height: 158,

          child: Container(

            decoration: BoxDecoration(

              color: _white80,

              borderRadius:

                  BorderRadius.circular(8 * scale),

            ),

          ),

        ),



        _pos(

          scale,

          left: 18,

          top: 634,

          width: 170,

          height: 26,

          child: Text(

            'Order Summary',

            style: _textStyle(

              scale,

              'Poppins',

              17,

              weight: FontWeight.w500,

              letterSpacing: 0.34,

            ),

          ),

        ),



        _summaryRow(

          scale,

          top: 665,

          label: 'Subtotal',

          value: '₹$_subtotal',

        ),



        _summaryRow(

          scale,

          top: 691,

          label: 'Delivery Fee',

          value: '₹$_deliveryFee',

        ),



        _summaryRow(

          scale,

          top: 717,

          label: 'Discount',

          value: '-₹$_discount',

          green: true,

        ),



        _divider(

          scale,

          left: 26,

          top: 748,

          width: 338,

          color: Colors.black,

        ),



        _pos(

          scale,

          left: 18,

          top: 753,

          width: 100,

          height: 29,

          child: Text(

            'Total',

            style: _textStyle(

              scale,

              'Poppins',

              19,

              weight: FontWeight.w600,

              letterSpacing: 0.38,

            ),

          ),

        ),



        _pos(

          scale,

          left: 290,

          top: 753,

          width: 78,

          height: 29,

          child: Align(

            alignment: Alignment.centerRight,

            child: Text(

              '₹$_total',

              style: _textStyle(

                scale,

                'Poppins',

                17,

                weight: FontWeight.w500,

              ),

            ),

          ),

        ),

      ],

    );

  }



  Widget _summaryRow(

    double scale, {

    required double top,

    required String label,

    required String value,

    bool green = false,

  }) {

    return Stack(

      children: [

        _pos(

          scale,

          left: 18,

          top: top,

          width: 150,

          height: 21,

          child: Text(

            label,

            style: _textStyle(

              scale,

              'Poppins',

              14,

              weight: FontWeight.w300,

              color: green ? _green : Colors.black,

              letterSpacing: 0.28,

            ),

          ),

        ),



        _pos(

          scale,

          left: 285,

          top: top,

          width: 82,

          height: 21,

          child: Align(

            alignment: Alignment.centerRight,

            child: Text(

              value,

              style: _textStyle(

                scale,

                'Poppins',

                14,

                color: green ? _green : Colors.black,

              ),

            ),

          ),

        ),

      ],

    );

  }



  // ===============================================================

  // CHECKOUT BUTTON

  // ===============================================================



  Widget _checkoutButton(double scale) {

    return _pos(

      scale,

      left: 9,

      top: 802,

      width: 372,

      height: 36,

      child: InkWell(

        borderRadius:

            BorderRadius.circular(8 * scale),


onTap: () {
  if (CartData.items.isEmpty) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Your cart is empty'),
      ),
    );
    return;
  }

  CartData.items.clear();
  CartData.couponDiscount = 0;

  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => const OrderConfirmedScreen(),
    ),
  );
},

        child: Container(

          decoration: BoxDecoration(

            color: _brown,

            borderRadius:

                BorderRadius.circular(8 * scale),

          ),

          child: Row(

            children: [

              SizedBox(width: 17 * scale),



              Text(

                'Proceed to Checkout',

                style: _textStyle(

                  scale,

                  'PT Sans',

                  20,

                  color: Colors.white,

                  letterSpacing: 0.4,

                ),

              ),



              SizedBox(width: 15 * scale),



              Container(

                width: 1 * scale,

                height: 26 * scale,

                color: Colors.white,

              ),



              const Spacer(),



              Text(

                '₹$_total',

                style: _textStyle(

                  scale,

                  'Poppins',

                  20,

                  weight: FontWeight.w600,

                  color: Colors.white,

                ),

              ),



              const Spacer(),



              Icon(

                Icons.chevron_right,

                size: 23 * scale,

                color: Colors.white,

              ),



              SizedBox(width: 8 * scale),

            ],

          ),

        ),

      ),

    );

  }

}