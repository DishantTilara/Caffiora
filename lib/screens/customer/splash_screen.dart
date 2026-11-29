import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'onboarding_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    // Full-screen mode for the Figma splash design.
    SystemChrome.setEnabledSystemUIMode(
      SystemUiMode.immersiveSticky,
    );

    // After 2 seconds, automatically open Screen 2.
    Timer(
      const Duration(seconds: 2),
      () {
        if (!mounted) return;

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) =>
                const OnboardingScreen(),
          ),
        );
      },
    );
  }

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
              // One uniform scale.
              final double scale =
                  constraints.maxWidth / 390;

              return Stack(
                children: [
                  // =================================
                  // CAFFIORA
                  // =================================
                  Positioned(
                    left: 0,
                    top: 345 * scale,
                    width: 390 * scale,
                    height: 65 * scale,
                    child: Text(
                      'CAFFIORA',
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      softWrap: false,
                      style: TextStyle(
                        fontFamily:
                            'Cormorant Garamond',
                        fontStyle:
                            FontStyle.normal,
                        fontWeight:
                            FontWeight.w600,

                        // Figma: 52px
                        fontSize: 52 * scale,

                        // Figma line-height: 63px
                        height: 63 / 52,

                        // Figma: 0.08em
                        // 52 x 0.08 = 4.16
                        letterSpacing:
                            4.16 * scale,

                        // Exact Figma: #3B2418
                        color:
                            const MaterialColor(
                          0xFF3B2418,
                          {},
                        ),
                      ),
                    ),
                  ),

                  // =================================
                  // GOLD LINE
                  // =================================
                  Positioned(
                    // Centered 145px line:
                    // (390 - 145) / 2 = 122.5
                    left: 122.5 * scale,
                    top: 410 * scale,
                    width: 145 * scale,
                    height: 2.6 * scale,
                    child: Container(
                      // Exact Figma: #C49A5A
                      color:
                          const MaterialColor(
                        0xFFC49A5A,
                        {},
                      ),
                    ),
                  ),

                  // =================================
                  // Crafted With Distinction
                  // =================================
                  Positioned(
                    // Centered 193px text:
                    // (390 - 193) / 2 = 98.5
                    left: 98.5 * scale,
                    top: 418 * scale,
                    width: 193 * scale,
                    height: 21 * scale,
                    child: Text(
                      'Crafted With Distinction',
                      textAlign:
                          TextAlign.center,
                      maxLines: 1,
                      softWrap: false,
                      style: TextStyle(
                        fontFamily:
                            'Quintessential',
                        fontStyle:
                            FontStyle.normal,
                        fontWeight:
                            FontWeight.w400,

                        // Figma: 14px
                        fontSize: 14 * scale,

                        // Figma line-height: 21px
                        height: 21 / 14,

                        // Figma: 0.16em
                        // 14 x 0.16 = 2.24
                        letterSpacing:
                            2.24 * scale,

                        // Exact Figma: #806653
                        color:
                            const MaterialColor(
                          0xFF806653,
                          {},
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