import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'login_screen.dart';

class OnboardingScreen3 extends StatelessWidget {
  const OnboardingScreen3({super.key});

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
                  // MAIN IMAGE
                  // =====================================
                  Positioned(
                    left: 45 * scale,
                    top: 70 * scale,
                    width: 300 * scale,
                    height: 300 * scale,
                    child: Image.asset(
                      'lib/assets/images/onboarding_coffee_your_way.png',
                      fit: BoxFit.contain,
                    ),
                  ),

                  // =====================================
                  // HEADING
                  // =====================================
                  Positioned(
                    left: 50 * scale,
                    top: 405 * scale,
                    width: 290 * scale,
                    height: 88 * scale,
                    child: Text(
                      'Coffee, Your Way',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontFamily: 'Playfair Display',
                        fontStyle: FontStyle.normal,
                        fontWeight: FontWeight.w600,

                        // Figma: 32px
                        fontSize: 32 * scale,

                        // Figma line-height: 42px
                        height: 42 / 32,

                        // Figma: 0.08em
                        letterSpacing: 2.56 * scale,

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
                    top: 510 * scale,
                    width: 310 * scale,
                    height: 78 * scale,
                    child: Text(
                      'Customize every cup exactly\n'
                      'how you like it and order\n'
                      'freshly brewed coffee in seconds.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontStyle: FontStyle.normal,
                        fontWeight: FontWeight.w400,

                        // Figma: 16px
                        fontSize: 16 * scale,

                        // Figma line-height: 26px
                        height: 26 / 16,

                        // Figma: 0.08em
                        letterSpacing: 1.28 * scale,

                        // Exact Figma: #7B6758
                        color: const MaterialColor(
                          0xFF7B6758,
                          {},
                        ),
                      ),
                    ),
                  ),

                  // =====================================
                  // DOT 1 - INACTIVE
                  // =====================================
                  Positioned(
                    left: 170 * scale,
                    top: 620 * scale,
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
                  // DOT 2 - INACTIVE
                  // =====================================
                  Positioned(
                    left: 188 * scale,
                    top: 620 * scale,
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
                  // DOT 3 - ACTIVE
                  // =====================================
                  Positioned(
                    left: 206 * scale,
                    top: 620 * scale,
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
                  // GET STARTED BUTTON
                  // Screen 4 -> Customer Login
                  // =====================================
                  Positioned(
                    left: 24 * scale,
                    top: 706 * scale,
                    width: 342 * scale,
                    height: 58 * scale,
                    child: GestureDetector(
                      onTap: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                const LoginScreen(),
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
                              color: Colors.black12,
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
                            'Get Started →',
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

                              // Figma: 0.08em
                              letterSpacing:
                                  1.36 * scale,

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