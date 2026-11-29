import 'package:flutter/material.dart';

import 'onboarding_screen_2.dart';
import 'login_screen.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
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
              // One uniform scale keeps Figma proportions.
              final double scale =
                  constraints.maxWidth / 390;

              return Stack(
                children: [
                  // =====================================
                  // SKIP
                  // Screen 2 -> Customer Login
                  // =====================================
                  Positioned(
                    left: 322 * scale,
                    top: 69 * scale,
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
                  // COFFEE IMAGE
                  // =====================================
                  Positioned(
                    left: 45 * scale,
                    top: 110 * scale,
                    width: 300 * scale,
                    height: 300 * scale,
                    child: Image.asset(
                      'lib/assets/images/onboarding_coffee.png',
                      fit: BoxFit.contain,
                    ),
                  ),

                  // =====================================
                  // HEADING
                  // =====================================
                  Positioned(
                    left: 43 * scale,
                    top: 435 * scale,
                    width: 304 * scale,
                    height: 90 * scale,
                    child: Text(
                      'Discover the Art of coffee',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontFamily: 'Playfair Display',
                        fontStyle: FontStyle.normal,
                        fontWeight: FontWeight.w600,

                        // Figma: 26px
                        fontSize: 26 * scale,

                        // Figma line-height: 22px
                        height: 22 / 26,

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
                    left: 40 * scale,
                    top: 535 * scale,
                    width: 310 * scale,
                    height: 52 * scale,
                    child: Text(
                      'Every cup is crafted with premium beans,\n'
                      'rich aromas, and timeless elegance.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontStyle: FontStyle.normal,
                        fontWeight: FontWeight.w400,

                        // Figma: 14px
                        fontSize: 14 * scale,

                        // Figma line-height: 26px
                        height: 26 / 14,

                        // Exact Figma: #7B6758
                        color: const MaterialColor(
                          0xFF7B6758,
                          {},
                        ),
                      ),
                    ),
                  ),

                  // =====================================
                  // DOT 1 - ACTIVE
                  // =====================================
                  Positioned(
                    left: 170 * scale,
                    top: 635 * scale,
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
                  // DOT 2 - INACTIVE
                  // =====================================
                  Positioned(
                    left: 190 * scale,
                    top: 636 * scale,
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
                  // DOT 3 - INACTIVE
                  // =====================================
                  Positioned(
                    left: 208 * scale,
                    top: 636 * scale,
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
                  // CONTINUE BUTTON
                  // Screen 2 -> Screen 3
                  // =====================================
                  Positioned(
                    left: 24 * scale,
                    top: 706 * scale,
                    width: 342 * scale,
                    height: 58 * scale,
                    child: GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                const OnboardingScreen2(),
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
                            18 * scale,
                          ),

                          boxShadow: [
                            BoxShadow(
                              // Same visual opacity without
                              // using withValues().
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

                              // Figma line-height: 26px
                              height: 26 / 17,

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