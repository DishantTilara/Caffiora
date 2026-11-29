import 'package:flutter/material.dart';

import 'package:flutter/services.dart';


import 'cart_data.dart';

class IcedLatteDetailsScreen extends StatefulWidget {

  const IcedLatteDetailsScreen({super.key});



  @override

  State<IcedLatteDetailsScreen> createState() =>

      _IcedLatteDetailsScreenState();

}



class _IcedLatteDetailsScreenState extends State<IcedLatteDetailsScreen> {

  bool _isFavorite = true;



  String _selectedSize = 'Medium 250ml';

  String _selectedMilk = 'Whole Milk';

  String _selectedSugar = 'Regular';



  int _quantity = 1;

  int get _selectedPrice {
    if (_selectedSize == 'Small 180ml') {
      return 209;
    } else if (_selectedSize == 'Medium 250ml') {
      return 269;
    } else {
      return 359;
    }
  }

  int get _totalPrice {
    return _selectedPrice * _quantity;
  }



  void _decreaseQuantity() {

    if (_quantity > 1) {

      setState(() {

        _quantity--;

      });

    }

  }



  void _increaseQuantity() {

    setState(() {

      _quantity++;

    });

  }



void _addToCart() {
  CartData.addItem(
    CartItem(
      name: 'Iced Latte',
      image: 'lib/assets/images/iced_latte.png',
      size: _selectedSize,
      milk: _selectedMilk,
      sugar: _selectedSugar,
      price: _selectedPrice,
      quantity: _quantity,
    ),
  );

  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Text(
          '$_quantity Iced Latte added to cart',
        ),
        duration: const Duration(milliseconds: 1200),
      ),
    );
}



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



                  // ==========================================

                  // FAVORITE HEART

                  // ==========================================

                  Positioned(

                    left: 310 * scale,

                    top: 50 * scale,

                    width: 34 * scale,

                    height: 34 * scale,

                    child: GestureDetector(

                      behavior: HitTestBehavior.opaque,

                      onTap: () {

                        setState(() {

                          _isFavorite = !_isFavorite;

                        });

                      },

                      child: Center(

                        child: Icon(

                          _isFavorite

                              ? Icons.favorite

                              : Icons.favorite_border,

                          size: 24 * scale,

                          color: _isFavorite

                              ? const MaterialColor(

                                  0xFFD7257D,

                                  {},

                                )

                              : const MaterialColor(

                                  0xFF2B1B14,

                                  {},

                                ),

                        ),

                      ),

                    ),

                  ),



                  // ==========================================

                  // BACK BUTTON

                  // ==========================================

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

                  // MAIN PRODUCT IMAGE

                  // ==========================================

                  Positioned(

                    left: 15 * scale,

                    top: 109 * scale,

                    width: 360 * scale,

                    height: 220 * scale,

                    child: Container(

                      decoration: BoxDecoration(

                        borderRadius: BorderRadius.circular(

                          20 * scale,

                        ),

                        boxShadow: [

                          BoxShadow(

                            color: Colors.black.withValues(

                              alpha: 0.12,

                            ),

                            offset: Offset(

                              0,

                              18 * scale,

                            ),

                            blurRadius: 30 * scale,

                          ),

                        ],

                      ),

                      child: ClipRRect(

                        borderRadius: BorderRadius.circular(

                          20 * scale,

                        ),

                        child: Image.asset(

                          'lib/assets/images/iced_latte.png',

                          fit: BoxFit.cover,

                        ),

                      ),

                    ),

                  ),



                  // ==========================================

                  // IMAGE INDICATORS

                  // ==========================================

                  Positioned(

                    left: 163 * scale,

                    top: 338 * scale,

                    child: _Dot(

                      scale: scale,

                      size: 10,

                      active: true,

                    ),

                  ),

                  Positioned(

                    left: 178 * scale,

                    top: 339 * scale,

                    child: _Dot(

                      scale: scale,

                      size: 8,

                    ),

                  ),

                  Positioned(

                    left: 191 * scale,

                    top: 339 * scale,

                    child: _Dot(

                      scale: scale,

                      size: 8,

                    ),

                  ),

                  Positioned(

                    left: 204 * scale,

                    top: 339 * scale,

                    child: _Dot(

                      scale: scale,

                      size: 8,

                    ),

                  ),

                  Positioned(

                    left: 217 * scale,

                    top: 339 * scale,

                    child: _Dot(

                      scale: scale,

                      size: 8,

                    ),

                  ),



                  // ==========================================

                  // PRODUCT NAME

                  // ==========================================

                  Positioned(

                    left: 15 * scale,

                    top: 356 * scale,

                    width: 190 * scale,

                    height: 35 * scale,

                    child: Text(

                      'Iced Latte',

                      maxLines: 1,

                      softWrap: false,

                      style: TextStyle(

                        fontFamily: 'Cormorant Garamond',

                        fontWeight: FontWeight.w700,

                        fontSize: 29 * scale,

                        height: 35 / 29,

                        color: const MaterialColor(

                          0xFF2B1B14,

                          {},

                        ),

                      ),

                    ),

                  ),



                  // PRICE

                  Positioned(

                    right: 29 * scale,

                    top: 365 * scale,

                    width: 48 * scale,

                    height: 18 * scale,

                    child: Text(

                      '₹$_selectedPrice',

                      textAlign: TextAlign.right,

                      maxLines: 1,

                      style: TextStyle(

                        fontFamily: 'Inter',

                        fontWeight: FontWeight.w600,

                        fontSize: 15 * scale,

                        height: 18 / 15,

                        color: Colors.black,

                      ),

                    ),

                  ),



                  // ==========================================

                  // RATING

                  // ==========================================

                  Positioned(

                    left: 15 * scale,

                    top: 395 * scale,

                    width: 16 * scale,

                    height: 16 * scale,

                    child: Icon(

                      Icons.star,

                      size: 16 * scale,

                      color: Colors.black,

                    ),

                  ),



                  Positioned(

                    left: 41 * scale,

                    top: 395 * scale,

                    width: 25 * scale,

                    height: 17 * scale,

                    child: Text(

                      '4.9',

                      style: TextStyle(

                        fontFamily: 'Inter',

                        fontWeight: FontWeight.w500,

                        fontSize: 14 * scale,

                        height: 17 / 14,

                        color: const MaterialColor(

                          0xFF6B5B52,

                          {},

                        ),

                      ),

                    ),

                  ),



                  Positioned(

                    left: 73 * scale,

                    top: 397 * scale,

                    width: 90 * scale,

                    height: 16 * scale,

                    child: Text(

                      '',

                      maxLines: 1,

                      style: TextStyle(

                        fontFamily: 'Geist',

                        fontWeight: FontWeight.w400,

                        fontSize: 12 * scale,

                        height: 16 / 12,

                        color: const MaterialColor(

                          0xFF6B5B52,

                          {},

                        ),

                      ),

                    ),

                  ),



                  // ==========================================

                  // DESCRIPTION

                  // ==========================================

                  Positioned(

                    left: 15 * scale,

                    top: 419 * scale,

                    width: 275 * scale,

                    height: 54 * scale,

                    child: Text(

                      'Chilled espresso with creamy milk,\n'

                      'served over ice for a smooth,\n'

                      'refreshing coffee experience.',

                      style: TextStyle(

                        fontFamily: 'Inria Serif',

                        fontWeight: FontWeight.w300,

                        fontSize: 15 * scale,

                        height: 18 / 15,

                        color: const MaterialColor(

                          0xFF2B1B14,

                          {},

                        ),

                      ),

                    ),

                  ),



                  // ==========================================

                  // SIZE

                  // ==========================================

                  Positioned(

                    left: 14 * scale,

                    top: 477 * scale,

                    child: _SectionTitle(

                      scale: scale,

                      text: 'Size',

                    ),

                  ),



                  Positioned(

                    left: 7 * scale,

                    top: 507 * scale,

                    width: 110 * scale,

                    height: 26 * scale,

                    child: _OptionButton(

                      scale: scale,

                      text: 'Small 180ml',

                      selected:

                          _selectedSize == 'Small 180ml',

                      onTap: () {

                        setState(() {

                          _selectedSize = 'Small 180ml';

                        });

                      },

                    ),

                  ),



                  Positioned(

                    left: 130 * scale,

                    top: 508 * scale,

                    width: 130 * scale,

                    height: 26 * scale,

                    child: _OptionButton(

                      scale: scale,

                      text: 'Medium 250ml',

                      selected:

                          _selectedSize == 'Medium 250ml',

                      onTap: () {

                        setState(() {

                          _selectedSize = 'Medium 250ml';

                        });

                      },

                    ),

                  ),



                  Positioned(

                    left: 273 * scale,

                    top: 509 * scale,

                    width: 110 * scale,

                    height: 26 * scale,

                    child: _OptionButton(

                      scale: scale,

                      text: 'Large 400ml',

                      selected:

                          _selectedSize == 'Large 400ml',

                      onTap: () {

                        setState(() {

                          _selectedSize = 'Large 400ml';

                        });

                      },

                    ),

                  ),



                  // ==========================================

                  // MILK

                  // ==========================================

                  Positioned(

                    left: 16 * scale,

                    top: 542 * scale,

                    child: _SectionTitle(

                      scale: scale,

                      text: 'Milk',

                    ),

                  ),



                  Positioned(

                    left: 8 * scale,

                    top: 571 * scale,

                    width: 110 * scale,

                    height: 26 * scale,

                    child: _OptionButton(

                      scale: scale,

                      text: 'Whole Milk',

                      selected:

                          _selectedMilk == 'Whole Milk',

                      onTap: () {

                        setState(() {

                          _selectedMilk = 'Whole Milk';

                        });

                      },

                    ),

                  ),



                  Positioned(

                    left: 140 * scale,

                    top: 571 * scale,

                    width: 120 * scale,

                    height: 26 * scale,

                    child: _OptionButton(

                      scale: scale,

                      text: 'Almond Milk',

                      selected:

                          _selectedMilk == 'Almond Milk',

                      onTap: () {

                        setState(() {

                          _selectedMilk = 'Almond Milk';

                        });

                      },

                    ),

                  ),



                  Positioned(

                    left: 282 * scale,

                    top: 571 * scale,

                    width: 90 * scale,

                    height: 26 * scale,

                    child: _OptionButton(

                      scale: scale,

                      text: 'Oat Milk',

                      selected:

                          _selectedMilk == 'Oat Milk',

                      onTap: () {

                        setState(() {

                          _selectedMilk = 'Oat Milk';

                        });

                      },

                    ),

                  ),



                  // ==========================================

                  // SUGAR

                  // ==========================================

                  Positioned(

                    left: 15 * scale,

                    top: 606 * scale,

                    child: _SectionTitle(

                      scale: scale,

                      text: 'Sugar',

                    ),

                  ),



                  Positioned(

                    left: 8 * scale,

                    top: 637 * scale,

                    width: 80 * scale,

                    height: 24 * scale,

                    child: _OptionButton(

                      scale: scale,

                      text: 'None',

                      selected: _selectedSugar == 'None',

                      onTap: () {

                        setState(() {

                          _selectedSugar = 'None';

                        });

                      },

                    ),

                  ),



                  Positioned(

                    left: 108 * scale,

                    top: 637 * scale,

                    width: 80 * scale,

                    height: 24 * scale,

                    child: _OptionButton(

                      scale: scale,

                      text: 'Less',

                      selected: _selectedSugar == 'Less',

                      onTap: () {

                        setState(() {

                          _selectedSugar = 'Less';

                        });

                      },

                    ),

                  ),



                  Positioned(

                    left: 207 * scale,

                    top: 637 * scale,

                    width: 80 * scale,

                    height: 24 * scale,

                    child: _OptionButton(

                      scale: scale,

                      text: 'Regular',

                      selected:

                          _selectedSugar == 'Regular',

                      onTap: () {

                        setState(() {

                          _selectedSugar = 'Regular';

                        });

                      },

                    ),

                  ),



                  Positioned(

                    left: 307 * scale,

                    top: 637 * scale,

                    width: 80 * scale,

                    height: 24 * scale,

                    child: _OptionButton(

                      scale: scale,

                      text: 'Extra',

                      selected: _selectedSugar == 'Extra',

                      onTap: () {

                        setState(() {

                          _selectedSugar = 'Extra';

                        });

                      },

                    ),

                  ),



                  // ==========================================

                  // QUANTITY

                  // ==========================================

                  Positioned(

                    left: 15 * scale,

                    top: 675 * scale,

                    child: _SectionTitle(

                      scale: scale,

                      text: 'Quantity',

                    ),

                  ),



                  Positioned(

                    left: 275 * scale,

                    top: 676 * scale,

                    width: 110 * scale,

                    height: 19 * scale,

                    child: Container(

                      decoration: BoxDecoration(

                        color: Colors.white,

                        borderRadius: BorderRadius.circular(

                          6 * scale,

                        ),

                      ),

                      child: Row(

                        children: [

                          Expanded(

                            child: GestureDetector(

                              behavior: HitTestBehavior.opaque,

                              onTap: _decreaseQuantity,

                              child: Center(

                                child: Icon(

                                  Icons.remove,

                                  size: 17 * scale,

                                  color: Colors.black,

                                ),

                              ),

                            ),

                          ),

                          Expanded(

                            child: Center(

                              child: Text(

                                '$_quantity',

                                style: TextStyle(

                                  fontFamily: 'Inter',

                                  fontWeight: FontWeight.w300,

                                  fontSize: 16 * scale,

                                  height: 19 / 16,

                                  color: Colors.black,

                                ),

                              ),

                            ),

                          ),

                          Expanded(

                            child: GestureDetector(

                              behavior: HitTestBehavior.opaque,

                              onTap: _increaseQuantity,

                              child: Center(

                                child: Icon(

                                  Icons.add,

                                  size: 17 * scale,

                                  color: Colors.black,

                                ),

                              ),

                            ),

                          ),

                        ],

                      ),

                    ),

                  ),



                  // ==========================================

                  // DIVIDER

                  // ==========================================

                  Positioned(

                    left: 10 * scale,

                    top: 711 * scale,

                    width: 370 * scale,

                    height: 1 * scale,

                    child: Container(

                      color: const MaterialColor(

                        0xFFE4CEBD,

                        {},

                      ),

                    ),

                  ),



                  // ==========================================

                  // YOU MAY ALSO LIKE

                  // ==========================================

                  Positioned(

                    left: 15 * scale,

                    top: 714 * scale,

                    width: 120 * scale,

                    height: 18 * scale,

                    child: Text(

                      'You may also like',

                      maxLines: 1,

                      style: TextStyle(

                        fontFamily: 'PT Sans',

                        fontWeight: FontWeight.w400,

                        fontSize: 14 * scale,

                        height: 18 / 14,

                        color: Colors.black,

                      ),

                    ),

                  ),



                  Positioned(

                    left: 306 * scale,

                    top: 711 * scale,

                    width: 78 * scale,

                    height: 24 * scale,

                    child: GestureDetector(

                      behavior: HitTestBehavior.opaque,

                      onTap: () {},

                      child: Row(

                        mainAxisAlignment: MainAxisAlignment.end,

                        children: [

                          Text(

                            'View all',

                            style: TextStyle(

                              fontFamily: 'PT Sans',

                              fontWeight: FontWeight.w400,

                              fontSize: 14 * scale,

                              height: 18 / 14,

                              color: Colors.black,

                            ),

                          ),

                          SizedBox(

                            width: 5 * scale,

                          ),

                          Icon(

                            Icons.arrow_forward_rounded,

                            size: 13 * scale,

                            color: Colors.black,

                          ),

                        ],

                      ),

                    ),

                  ),



                  // ==========================================

                  // RECOMMENDATION CARDS

                  // ==========================================

                  Positioned(

                    left: 15 * scale,

                    top: 737 * scale,

                    width: 90 * scale,

                    height: 64 * scale,

                    child: _RecommendationCard(
  scale: scale,
  image: 'lib/assets/images/product_italian_roast.png',
  title: 'ITALIAN ROAST',
  price: '₹249',
  rating: '4.9',
),

                  ),



                  Positioned(

                    left: 122 * scale,

                    top: 738 * scale,

                    width: 90 * scale,

                    height: 64 * scale,

                    child: _RecommendationCard(

                      scale: scale,

                      image: 'lib/assets/images/cappuccino.png',

                      title: 'CAPPUCCINO',

                      price: '₹319',

                      rating: '4.7',

                    ),

                  ),



                  Positioned(

                    left: 228 * scale,

                    top: 738 * scale,

                    width: 90 * scale,

                    height: 64 * scale,

                    child: _RecommendationCard(

                      scale: scale,

                      image:

                          'lib/assets/images/velvet_croissant.png',

                      title: 'VELVET CROISSANT',

                      price: '₹239',

                      rating: '4.9',

                    ),

                  ),



                  Positioned(

                    left: 334 * scale,

                    top: 738 * scale,

                    width: 90 * scale,

                    height: 64 * scale,

                    child: _RecommendationCard(

                      scale: scale,

                      image:

                          'lib/assets/images/stroopwafel_cupcake.png',

                      title: 'STROOPWAFEL',

                      price: '₹289',

                      rating: '',

                    ),

                  ),



                  // ==========================================

                  // BOTTOM CART BAR

                  // ==========================================

                  Positioned(

                    left: 0,

                    top: 806 * scale,

                    width: 390 * scale,

                    height: 38 * scale,

                    child: Container(

                      decoration: BoxDecoration(

                        color: const MaterialColor(

                          0xFF452B19,

                          {},

                        ),

                        borderRadius: BorderRadius.only(

                          topLeft: Radius.circular(

                            18 * scale,

                          ),

                          topRight: Radius.circular(

                            18 * scale,

                          ),

                        ),

                      ),

                    ),

                  ),



                  // Total

                  Positioned(

                    left: 26 * scale,

                    top: 805 * scale,

                    width: 55 * scale,

                    height: 17 * scale,

                    child: Text(

                      'Total',

                      style: TextStyle(

                        fontFamily: 'PT Sans',

                        fontWeight: FontWeight.w400,

                        fontSize: 13 * scale,

                        height: 17 / 13,

                        color: Colors.white,

                      ),

                    ),

                  ),



                  // Total price

                  Positioned(

                    left: 26 * scale,

                    top: 824 * scale,

                    width: 55 * scale,

                    height: 18 * scale,

                    child: Text(

                     '₹$_totalPrice',

                      style: TextStyle(

                        fontFamily: 'Inter',

                        fontWeight: FontWeight.w600,

                        fontSize: 15 * scale,

                        height: 18 / 15,

                        color: Colors.white,

                      ),

                    ),

                  ),



                  // Divider in bottom bar

                  Positioned(

                    left: 181 * scale,

                    top: 810 * scale,

                    width: 1 * scale,

                    height: 30 * scale,

                    child: Container(

                      color: Colors.white,

                    ),

                  ),



                  // Add to cart button

                  Positioned(

                    left: 245 * scale,

                    top: 815 * scale,

                    width: 110 * scale,

                    height: 20 * scale,

                    child: Material(

                      color: Colors.white,

                      borderRadius: BorderRadius.circular(

                        6 * scale,

                      ),

                      child: InkWell(

                        borderRadius: BorderRadius.circular(

                          6 * scale,

                        ),

                        onTap: _addToCart,

                        child: Row(

                          mainAxisAlignment:

                              MainAxisAlignment.center,

                          children: [

                            Text(

                              'Add to Cart',

                              maxLines: 1,

                              style: TextStyle(

                                fontFamily: 'Poppins',

                                fontWeight: FontWeight.w600,

                                fontSize: 8 * scale,

                                height: 12 / 8,

                                letterSpacing: 0.64 * scale,

                                color: const MaterialColor(

                                  0xFF2B1B14,

                                  {},

                                ),

                              ),

                            ),

                            SizedBox(

                              width: 5 * scale,

                            ),

                            Icon(

                              Icons.shopping_cart_outlined,

                              size: 14 * scale,

                              color: Colors.black,

                            ),

                          ],

                        ),

                      ),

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

// DOT

// ==========================================================



class _Dot extends StatelessWidget {

  final double scale;

  final double size;

  final bool active;



  const _Dot({

    required this.scale,

    required this.size,

    this.active = false,

  });



  @override

  Widget build(BuildContext context) {

    return Container(

      width: size * scale,

      height: size * scale,

      decoration: BoxDecoration(

        shape: BoxShape.circle,

        color: active

            ? const MaterialColor(

                0xFF6F4E37,

                {},

              )

            : const MaterialColor(

                0xFFDDC2AD,

                {},

              ),

      ),

    );

  }

}



// ==========================================================

// SECTION TITLE

// ==========================================================



class _SectionTitle extends StatelessWidget {

  final double scale;

  final String text;



  const _SectionTitle({

    required this.scale,

    required this.text,

  });



  @override

  Widget build(BuildContext context) {

    return Text(

      text,

      maxLines: 1,

      style: TextStyle(

        fontFamily: 'PT Sans',

        fontWeight: FontWeight.w400,

        fontSize: 17 * scale,

        height: 22 / 17,

        color: Colors.black,

      ),

    );

  }

}



// ==========================================================

// SIZE / MILK / SUGAR OPTION

// ==========================================================



class _OptionButton extends StatelessWidget {

  final double scale;

  final String text;

  final bool selected;

  final VoidCallback onTap;



  const _OptionButton({

    required this.scale,

    required this.text,

    required this.selected,

    required this.onTap,

  });



  @override

  Widget build(BuildContext context) {

    return Material(

      color: selected

          ? const MaterialColor(

              0xFFE4CEBD,

              {},

            )

          : Colors.white,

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

                fontFamily: 'Ponomar',

                fontWeight: FontWeight.w400,

                fontSize: 14 * scale,

                height: 23 / 14,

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



// ==========================================================

// RECOMMENDATION CARD

// ==========================================================



class _RecommendationCard extends StatelessWidget {

  final double scale;

  final String image;

  final String title;

  final String price;

  final String rating;



  const _RecommendationCard({

    required this.scale,

    required this.image,

    required this.title,

    required this.price,

    required this.rating,

  });



  @override

  Widget build(BuildContext context) {

    return Container(

      decoration: BoxDecoration(

        color: Colors.white,

        borderRadius: BorderRadius.circular(

          16 * scale,

        ),

      ),

      child: Stack(

        children: [

          Positioned(

            left: 0,

            top: 0,

            width: 90 * scale,

            height: 40 * scale,

            child: ClipRRect(

              borderRadius: BorderRadius.only(

                topLeft: Radius.circular(

                  16 * scale,

                ),

                topRight: Radius.circular(

                  16 * scale,

                ),

              ),

              child: Image.asset(

                image,

                fit: BoxFit.cover,

              ),

            ),

          ),



          Positioned(

            right: 5 * scale,

            top: 4 * scale,

            child: Icon(

              Icons.favorite_border,

              size: 10 * scale,

              color: Colors.white,

            ),

          ),



          Positioned(

            left: 4 * scale,

            top: 39 * scale,

            width: 82 * scale,

            height: 14 * scale,

            child: FittedBox(

              fit: BoxFit.scaleDown,

              alignment: Alignment.centerLeft,

              child: Text(

                title,

                maxLines: 1,

                style: TextStyle(

                  fontFamily: 'Cormorant SC',

                  fontWeight: FontWeight.w600,

                  fontSize: 10 * scale,

                  height: 12 / 10,

                  letterSpacing: 0.6 * scale,

                  color: Colors.black,

                ),

              ),

            ),

          ),



          Positioned(

            left: 11 * scale,

            top: 54 * scale,

            child: Text(

              price,

              style: TextStyle(

                fontFamily: 'Inter',

                fontWeight: FontWeight.w400,

                fontSize: 7 * scale,

                height: 8 / 7,

                color: Colors.black,

              ),

            ),

          ),



          if (rating.isNotEmpty)

            Positioned(

              right: 11 * scale,

              top: 53 * scale,

              child: Row(

                children: [

                  Icon(

                    Icons.star,

                    size: 7 * scale,

                    color: Colors.black,

                  ),

                  SizedBox(

                    width: 3 * scale,

                  ),

                  Text(

                    rating,

                    style: TextStyle(

                      fontFamily: 'Inter',

                      fontWeight: FontWeight.w500,

                      fontSize: 7 * scale,

                      height: 8 / 7,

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

    );

  }

}