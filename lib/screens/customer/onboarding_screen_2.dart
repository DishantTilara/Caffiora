import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'onboarding_screen_3.dart';
import 'login_screen.dart';

class OnboardingScreen2 extends StatelessWidget {
  const OnboardingScreen2({super.key});

  @override
  Widget build(BuildContext context) {
    SystemChrome.setEnabledSystemUIMode(
      SystemUiMode.immersiveSticky,
    );

    return Scaffold(
      // Exact Figma background: #F3E9D8
      backgroundColor: const MaterialColor(
        0xFFF3E9D8,
        {},
      ),

      body: Center(
        child: AspectRatio(
          // Exact Figma frame: 390 x 844
          aspectRatio: 390 / 844,

          child: LayoutBuilder(
            builder: (context, constraints) {
              final double scale =
                  constraints.maxWidth / 390;

              return Stack(
                children: [
                  // =====================================
                  // SKIP
                  // Screen 3 -> Customer Login
                  // =====================================
                  Positioned(
                    left: 322 * scale,
                    top: 60 * scale,
                    width: 44 * scale,
                    height: 22 * scale,
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                const LoginScreen(),
                          ),
                        );
                      },
                      child: Text(
                        'Skip',
                        textAlign: TextAlign.center,
                        maxLines: 1,
                        softWrap: false,
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontStyle: FontStyle.normal,
                          fontWeight: FontWeight.w500,
                          fontSize: 15 * scale,
                          height: 22 / 15,

                          // Figma: 0.08em
                          letterSpacing: 1.2 * scale,

                          // Exact Figma: #8C7460
                          color: const MaterialColor(
                            0xFF8C7460,
                            {},
                          ),
                        ),
                      ),
                    ),
                  ),

                  // =====================================
                  // PREMIUM COFFEE IMAGE
                  // =====================================
                  Positioned(
                    left: 35 * scale,
                    top: 95 * scale,
                    width: 320 * scale,
                    height: 320 * scale,
                    child: Image.asset(
                      'lib/assets/images/onboarding_premium_coffee.png',
                      fit: BoxFit.contain,
                    ),
                  ),

                  // =====================================
                  // HEADING
                  // =====================================
                  Positioned(
                    left: 45 * scale,
                    top: 438 * scale,
                    width: 300 * scale,
                    height: 86 * scale,
                    child: Text(
                      'From Bean To Perfect Brew',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontFamily: 'Playfair Display',
                        fontStyle: FontStyle.normal,
                        fontWeight: FontWeight.w700,

                        // Figma: 20px
                        fontSize: 20 * scale,

                        // Figma line-height: 42px
                        height: 42 / 20,

                        // Figma: 0.08em
                        letterSpacing: 1.6 * scale,

                        // Exact Figma: #2E1E16
                        color: const MaterialColor(
                          0xFF2E1E16,
                          {},
                        ),
                      ),
                    ),
                  ),

                  // =====================================
                  // DESCRIPTION
                  // =====================================
                  Positioned(
                    left: 37 * scale,
                    top: 492 * scale,
                    width: 315 * scale,
                    height: 118 * scale,
                    child: Text(
                      'Experience handpicked beans, expert roasting, '
                      'and rich flavors crafted for every coffee lover.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontStyle: FontStyle.normal,
                        fontWeight: FontWeight.w400,

                        // Figma: 16px
                        fontSize: 16 * scale,

                        // Figma line-height: 42px
                        height: 42 / 16,

                        // Exact Figma: #000000
                        color: Colors.black,
                      ),
                    ),
                  ),

                  // =====================================
                  // DOT 1 - INACTIVE
                  // =====================================
                  Positioned(
                    left: 170 * scale,
                    top: 640 * scale,
                    width: 8 * scale,
                    height: 8 * scale,
                    child: Container(
                      decoration: const BoxDecoration(
                        color: MaterialColor(
                          0xFFD9CEC5,
                          {},
                        ),
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),

                  // =====================================
                  // DOT 2 - ACTIVE
                  // =====================================
                  Positioned(
                    left: 188 * scale,
                    top: 639 * scale,
                    width: 10 * scale,
                    height: 10 * scale,
                    child: Container(
                      decoration: const BoxDecoration(
                        color: MaterialColor(
                          0xFF6F4E37,
                          {},
                        ),
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),

                  // =====================================
                  // DOT 3 - INACTIVE
                  // =====================================
                  Positioned(
                    left: 208 * scale,
                    top: 640 * scale,
                    width: 8 * scale,
                    height: 8 * scale,
                    child: Container(
                      decoration: const BoxDecoration(
                        color: MaterialColor(
                          0xFFD9CEC5,
                          {},
                        ),
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),

                  // =====================================
                  // PREVIOUS BUTTON
                  // Screen 3 -> Screen 2
                  // =====================================
                  Positioned(
                    left: 24 * scale,
                    top: 708 * scale,
                    width: 110 * scale,
                    height: 56 * scale,
                    child: GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: const MaterialColor(
                              0xFF6F4E37,
                              {},
                            ),
                            width: 1 * scale,
                          ),
                          borderRadius:
                              BorderRadius.circular(
                            16 * scale,
                          ),
                        ),
                        child: Center(
                          child: Text(
                            '← Previous',
                            textAlign: TextAlign.center,
                            maxLines: 1,
                            softWrap: false,
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontStyle:
                                  FontStyle.normal,
                              fontWeight:
                                  FontWeight.w500,
                              fontSize: 15 * scale,
                              height: 42 / 15,
                              color:
                                  const MaterialColor(
                                0xFF6F4E37,
                                {},
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),

                  // =====================================
                  // CONTINUE BUTTON
                  // Screen 3 -> Screen 4
                  // =====================================
                  Positioned(
                    left: 146 * scale,
                    top: 708 * scale,
                    width: 220 * scale,
                    height: 56 * scale,
                    child: GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                const OnboardingScreen3(),
                          ),
                        );
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          // Exact Figma: #6F4E37
                          color: const MaterialColor(
                            0xFF6F4E37,
                            {},
                          ),

                          borderRadius:
                              BorderRadius.circular(
                            16 * scale,
                          ),

                          boxShadow: [
                            BoxShadow(
                              // rgba(0,0,0,0.12)
                              color: const MaterialColor(
                                0x1F000000,
                                {},
                              ),
                              offset: Offset(
                                0,
                                10 * scale,
                              ),
                              blurRadius: 24 * scale,
                            ),
                          ],
                        ),

                        child: Center(
                          child: Text(
                            'Continue →',
                            textAlign: TextAlign.center,
                            maxLines: 1,
                            softWrap: false,
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontStyle:
                                  FontStyle.normal,
                              fontWeight:
                                  FontWeight.w600,

                              // Figma: 17px
                              fontSize: 17 * scale,

                              // Figma line-height: 42px
                              height: 42 / 17,

                              color: Colors.white,
                            ),
                          ),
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