import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../customer/login_screen.dart';
import '../staff/staff_login_screen.dart';
import 'admin_dashboard_screen.dart';

const String _demoAdminEmail = String.fromEnvironment(
  'DEMO_ADMIN_EMAIL',
  defaultValue: 'admin@caffiora.com',
);

const String _demoAdminPassword = String.fromEnvironment(
  'DEMO_ADMIN_PASSWORD',
  defaultValue: 'Admin@123',
);

class AdminLoginScreen extends StatefulWidget {
  const AdminLoginScreen({super.key});

  @override
  State<AdminLoginScreen> createState() => _AdminLoginScreenState();
}

class _AdminLoginScreenState extends State<AdminLoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _obscurePassword = true;
  bool _rememberMe = false;
  bool _hasAttemptedLogin = false;
  String? _emailError;
  String? _passwordError;
  String? _credentialsError;

  static const MaterialColor _errorRed = MaterialColor(0xFFD32F2F, {});

  @override
  void initState() {
    super.initState();

    _emailController.addListener(_updateValidation);
    _passwordController.addListener(_updateValidation);
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _updateValidation() {
    if (!_hasAttemptedLogin) {
      return;
    }

    final String email = _emailController.text.trim();
    final String password = _passwordController.text;
    setState(() {
      _emailError = email.isEmpty
          ? 'Email address is required'
          : !RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(email)
          ? 'Enter a valid email address'
          : null;
      _passwordError = password.isEmpty ? 'Password is required' : null;
      _credentialsError = null;
    });
  }

  void _login() {
    FocusScope.of(context).unfocus();
    _hasAttemptedLogin = true;
    _updateValidation();

    if (_emailError != null || _passwordError != null) {
      return;
    }

    if (_demoAdminEmail.isEmpty || _demoAdminPassword.isEmpty) {
      setState(() {
        _credentialsError =
            'Demo admin login is not configured. Provide '
            'DEMO_ADMIN_EMAIL and DEMO_ADMIN_PASSWORD with --dart-define.';
      });
      return;
    }

    final String email = _emailController.text.trim();
    final String password = _passwordController.text;
    if (email.toLowerCase() != _demoAdminEmail.trim().toLowerCase() ||
        password != _demoAdminPassword) {
      setState(() {
        _credentialsError = 'Invalid email or password';
      });
      return;
    }

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const AdminDashboardScreen()),
    );
  }

  void _openCustomer() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const LoginScreen()),
    );
  }

  void _openStaff() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const StaffLoginScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: const MaterialColor(0xFFF3E9D8, {}),
      body: LayoutBuilder(
        builder: (context, viewportConstraints) {
          final Widget screen = Center(
            child: AspectRatio(
              aspectRatio: 390 / 844,
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final double scale = constraints.maxWidth / 390;
                  final double emailErrorOffset = _emailError == null
                      ? 0
                      : 22 * scale;
                  final double passwordErrorOffset =
                      _passwordError == null && _credentialsError == null
                      ? 0
                      : 22 * scale;

                  return Stack(
                    children: [
                      // =====================================
                      // CAFFIORA
                      // =====================================
                      Positioned(
                        left: 0,
                        top: 80 * scale,
                        width: 390 * scale,
                        height: 65 * scale,
                        child: Text(
                          'CAFFIORA',
                          textAlign: TextAlign.center,
                          maxLines: 1,
                          softWrap: false,
                          style: TextStyle(
                            fontFamily: 'Cormorant Garamond',
                            fontWeight: FontWeight.w600,
                            fontSize: 52 * scale,
                            height: 63 / 52,
                            letterSpacing: 4.16 * scale,
                            color: const MaterialColor(0xFF3B2418, {}),
                          ),
                        ),
                      ),

                      // =====================================
                      // TAGLINE
                      // =====================================
                      Positioned(
                        left: 84 * scale,
                        top: 145 * scale,
                        width: 213 * scale,
                        height: 21 * scale,
                        child: Text(
                          'Crafted With Distinction',
                          textAlign: TextAlign.center,
                          maxLines: 1,
                          softWrap: false,
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w500,
                            fontSize: 14 * scale,
                            height: 21 / 14,
                            letterSpacing: 1.96 * scale,
                            color: const MaterialColor(0xFF8C7460, {}),
                          ),
                        ),
                      ),

                      // =====================================
                      // ADMIN LOGIN
                      // =====================================
                      Positioned(
                        left: 72 * scale,
                        top: 207 * scale,
                        width: 245 * scale,
                        height: 44 * scale,
                        child: Text(
                          'Admin Login',
                          textAlign: TextAlign.center,
                          maxLines: 1,
                          softWrap: false,
                          style: TextStyle(
                            fontFamily: 'Playfair Display',
                            fontWeight: FontWeight.w700,
                            fontSize: 36 * scale,
                            height: 44 / 36,
                            letterSpacing: 2.88 * scale,
                            color: const MaterialColor(0xFF2E1E16, {}),
                          ),
                        ),
                      ),

                      // =====================================
                      // SUBTITLE
                      // =====================================
                      Positioned(
                        left: 38 * scale,
                        top: 255 * scale,
                        width: 313 * scale,
                        height: 52 * scale,
                        child: Text(
                          'Welcome! Please sign in to\n'
                          'access your admin dashboard.',
                          textAlign: TextAlign.center,
                          maxLines: 2,
                          softWrap: false,
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w500,
                            fontSize: 16 * scale,
                            height: 26 / 16,
                            letterSpacing: 2.24 * scale,
                            color: const MaterialColor(0xFF7B6758, {}),
                          ),
                        ),
                      ),

                      // =====================================
                      // CONTINUE AS BACKGROUND
                      // =====================================
                      Positioned(
                        left: 11 * scale,
                        top: 333 * scale,
                        width: 142 * scale,
                        height: 30 * scale,
                        child: Container(
                          decoration: BoxDecoration(
                            color: const MaterialColor(0x997B6758, {}),
                            borderRadius: BorderRadius.circular(22 * scale),
                          ),
                        ),
                      ),

                      // =====================================
                      // CONTINUE AS
                      // =====================================
                      Positioned(
                        left: 18 * scale,
                        top: 326 * scale,
                        width: 126 * scale,
                        height: 44 * scale,
                        child: Text(
                          'Continue As',
                          textAlign: TextAlign.center,
                          maxLines: 1,
                          softWrap: false,
                          style: TextStyle(
                            fontFamily: 'Playfair Display',
                            fontWeight: FontWeight.w700,
                            fontSize: 18 * scale,
                            height: 44 / 18,
                            letterSpacing: 2.52 * scale,
                            color: const MaterialColor(0xFF2E1E16, {}),
                          ),
                        ),
                      ),

                      // =====================================
                      // CUSTOMER TAB - FIXED WIDTH
                      // =====================================
                      Positioned(
                        left: 5 * scale,
                        top: 375 * scale,
                        width: 110 * scale,
                        height: 44 * scale,
                        child: GestureDetector(
                          behavior: HitTestBehavior.opaque,
                          onTap: _openCustomer,
                          child: Center(
                            child: Text(
                              'Customer',
                              textAlign: TextAlign.center,
                              maxLines: 1,
                              softWrap: false,
                              style: TextStyle(
                                fontFamily: 'Playfair Display',
                                fontWeight: FontWeight.w700,
                                fontSize: 15 * scale,
                                height: 44 / 15,
                                letterSpacing: 2.1 * scale,
                                color: const MaterialColor(0xA63B2418, {}),
                              ),
                            ),
                          ),
                        ),
                      ),

                      // Customer inactive line
                      Positioned(
                        left: 18 * scale,
                        top: 422 * scale,
                        width: 84 * scale,
                        height: 1 * scale,
                        child: Container(
                          color: const MaterialColor(0xA63B2418, {}),
                        ),
                      ),

                      // =====================================
                      // STAFF TAB
                      // =====================================
                      Positioned(
                        left: 153 * scale,
                        top: 375 * scale,
                        width: 84 * scale,
                        height: 44 * scale,
                        child: GestureDetector(
                          behavior: HitTestBehavior.opaque,
                          onTap: _openStaff,
                          child: Center(
                            child: Text(
                              'Staff',
                              textAlign: TextAlign.center,
                              maxLines: 1,
                              softWrap: false,
                              style: TextStyle(
                                fontFamily: 'Playfair Display',
                                fontWeight: FontWeight.w700,
                                fontSize: 15 * scale,
                                height: 44 / 15,
                                letterSpacing: 2.1 * scale,
                                color: const MaterialColor(0xA63B2418, {}),
                              ),
                            ),
                          ),
                        ),
                      ),

                      // Staff inactive line
                      Positioned(
                        left: 153 * scale,
                        top: 422 * scale,
                        width: 84 * scale,
                        height: 1 * scale,
                        child: Container(
                          color: const MaterialColor(0xA63B2418, {}),
                        ),
                      ),

                      // =====================================
                      // ADMIN TAB - ACTIVE
                      // =====================================
                      Positioned(
                        left: 288 * scale,
                        top: 375 * scale,
                        width: 84 * scale,
                        height: 44 * scale,
                        child: Center(
                          child: Text(
                            'Admin',
                            textAlign: TextAlign.center,
                            maxLines: 1,
                            softWrap: false,
                            style: TextStyle(
                              fontFamily: 'Playfair Display',
                              fontWeight: FontWeight.w700,
                              fontSize: 15 * scale,
                              height: 44 / 15,
                              letterSpacing: 2.1 * scale,
                              color: const MaterialColor(0xFF3B2418, {}),
                            ),
                          ),
                        ),
                      ),

                      // Admin active line
                      Positioned(
                        left: 288 * scale,
                        top: 422 * scale,
                        width: 84 * scale,
                        height: 1.5 * scale,
                        child: Container(
                          color: const MaterialColor(0xFF3B2418, {}),
                        ),
                      ),

                      // =====================================
                      // EMAIL
                      // =====================================
                      Positioned(
                        left: 36 * scale,
                        top: 462 * scale,
                        width: 308 * scale,
                        height: 50 * scale,
                        child: TextField(
                          controller: _emailController,
                          keyboardType: TextInputType.emailAddress,
                          textInputAction: TextInputAction.next,
                          onSubmitted: (_) {
                            FocusScope.of(context).nextFocus();
                          },
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 16 * scale,
                            letterSpacing: 1.5 * scale,
                          ),
                          decoration: InputDecoration(
                            filled: true,
                            fillColor: Colors.white,
                            hintText: 'Email Address',
                            hintStyle: TextStyle(
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w400,
                              fontSize: 16 * scale,
                              height: 26 / 16,
                              letterSpacing: 2.24 * scale,
                              color: const MaterialColor(0x8C000000, {}),
                            ),
                            prefixIcon: Icon(
                              Icons.email_outlined,
                              size: 28 * scale,
                              color: Colors.black,
                            ),
                            contentPadding: EdgeInsets.symmetric(
                              vertical: 12 * scale,
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8 * scale),
                              borderSide: BorderSide(
                                color:
                                    _emailError != null ||
                                        _credentialsError != null
                                    ? _errorRed
                                    : Colors.black,
                                width: 0.6 * scale,
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8 * scale),
                              borderSide: BorderSide(
                                color:
                                    _emailError != null ||
                                        _credentialsError != null
                                    ? _errorRed
                                    : const MaterialColor(0xFF3B2418, {}),
                                width: 1 * scale,
                              ),
                            ),
                          ),
                        ),
                      ),

                      if (_emailError != null)
                        Positioned(
                          left: 38 * scale,
                          top: 514 * scale,
                          width: 304 * scale,
                          height: 18 * scale,
                          child: Text(
                            _emailError!,
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 11 * scale,
                              height: 14 / 11,
                              color: _errorRed,
                            ),
                          ),
                        ),

                      // =====================================
                      // PASSWORD
                      // =====================================
                      Positioned(
                        left: 36 * scale,
                        top: (540 * scale) + emailErrorOffset,
                        width: 308 * scale,
                        height: 50 * scale,
                        child: TextField(
                          controller: _passwordController,
                          obscureText: _obscurePassword,
                          textInputAction: TextInputAction.done,
                          onSubmitted: (_) => _login(),
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 16 * scale,
                            letterSpacing: 1.5 * scale,
                          ),
                          decoration: InputDecoration(
                            filled: true,
                            fillColor: Colors.white,
                            hintText: 'Password',
                            hintStyle: TextStyle(
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w400,
                              fontSize: 16 * scale,
                              height: 26 / 16,
                              letterSpacing: 2.24 * scale,
                              color: const MaterialColor(0x8C000000, {}),
                            ),
                            prefixIcon: Icon(
                              Icons.lock_outline,
                              size: 28 * scale,
                              color: Colors.black,
                            ),
                            suffixIcon: IconButton(
                              padding: EdgeInsets.zero,
                              onPressed: () {
                                setState(() {
                                  _obscurePassword = !_obscurePassword;
                                });
                              },
                              icon: Icon(
                                _obscurePassword
                                    ? Icons.visibility_outlined
                                    : Icons.visibility_off_outlined,
                                size: 24 * scale,
                                color: Colors.black,
                              ),
                            ),
                            contentPadding: EdgeInsets.symmetric(
                              vertical: 12 * scale,
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8 * scale),
                              borderSide: BorderSide(
                                color:
                                    _passwordError != null ||
                                        _credentialsError != null
                                    ? _errorRed
                                    : Colors.black,
                                width: 0.6 * scale,
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8 * scale),
                              borderSide: BorderSide(
                                color:
                                    _passwordError != null ||
                                        _credentialsError != null
                                    ? _errorRed
                                    : const MaterialColor(0xFF3B2418, {}),
                                width: 1 * scale,
                              ),
                            ),
                          ),
                        ),
                      ),

                      if (_passwordError != null || _credentialsError != null)
                        Positioned(
                          left: 38 * scale,
                          top: (592 * scale) + emailErrorOffset,
                          width: 304 * scale,
                          height: 18 * scale,
                          child: Text(
                            _passwordError ?? _credentialsError!,
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 11 * scale,
                              height: 14 / 11,
                              color: _errorRed,
                            ),
                          ),
                        ),

                      // =====================================
                      // REMEMBER ME
                      // =====================================
                      Positioned(
                        left: 44 * scale,
                        top:
                            (608 * scale) +
                            emailErrorOffset +
                            passwordErrorOffset,
                        width: 145 * scale,
                        height: 25 * scale,
                        child: GestureDetector(
                          behavior: HitTestBehavior.opaque,
                          onTap: () {
                            setState(() {
                              _rememberMe = !_rememberMe;
                            });
                          },
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            alignment: Alignment.centerLeft,
                            child: Row(
                              children: [
                                Container(
                                  width: 20 * scale,
                                  height: 20 * scale,
                                  decoration: BoxDecoration(
                                    color: _rememberMe
                                        ? const MaterialColor(0xFF3B2418, {})
                                        : Colors.transparent,
                                    border: Border.all(
                                      color: Colors.black,
                                      width: 0.7 * scale,
                                    ),
                                    borderRadius: BorderRadius.circular(
                                      6 * scale,
                                    ),
                                  ),
                                  child: _rememberMe
                                      ? Icon(
                                          Icons.check,
                                          size: 14 * scale,
                                          color: Colors.white,
                                        )
                                      : null,
                                ),
                                SizedBox(width: 10 * scale),
                                Text(
                                  'Remember me',
                                  maxLines: 1,
                                  softWrap: false,
                                  style: TextStyle(
                                    fontFamily: 'Poppins',
                                    fontWeight: FontWeight.w300,
                                    fontSize: 12 * scale,
                                    height: 18 / 12,
                                    letterSpacing: 0.96 * scale,
                                    color: Colors.black,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),

                      // =====================================
                      // FORGOT PASSWORD - FIXED
                      // =====================================
                      Positioned(
                        left: 211 * scale,
                        top:
                            (608 * scale) +
                            emailErrorOffset +
                            passwordErrorOffset,
                        width: 150 * scale,
                        height: 25 * scale,
                        child: Center(
                          child: Text(
                            'Forgot Password?',
                            textAlign: TextAlign.center,
                            maxLines: 1,
                            softWrap: false,
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w600,
                              fontSize: 12 * scale,
                              height: 18 / 12,
                              letterSpacing: 0.96 * scale,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ),
                      // =====================================
                      // LOGIN BUTTON
                      // =====================================
                      Positioned(
                        left: 36 * scale,
                        top:
                            (651 * scale) +
                            emailErrorOffset +
                            passwordErrorOffset,
                        width: 308 * scale,
                        height: 50 * scale,
                        child: GestureDetector(
                          behavior: HitTestBehavior.opaque,
                          onTap: _login,
                          child: Container(
                            decoration: BoxDecoration(
                              color: const MaterialColor(0xFF3B2418, {}),
                              border: Border.all(
                                color: Colors.black,
                                width: 0.6 * scale,
                              ),
                              borderRadius: BorderRadius.circular(8 * scale),
                            ),
                            child: Center(
                              child: Text(
                                'Login',
                                textAlign: TextAlign.center,
                                maxLines: 1,
                                softWrap: false,
                                style: TextStyle(
                                  fontFamily: 'Ponomar',
                                  fontWeight: FontWeight.w400,
                                  fontSize: 24 * scale,
                                  height: 39 / 24,
                                  letterSpacing: 2.4 * scale,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      // =====================================
                      // BOTTOM TEXT
                      // =====================================
                      Positioned(
                        left: 41 * scale,
                        top: 785 * scale,
                        width: 307 * scale,
                        height: 26 * scale,
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text(
                            'Secure access for CAFFIORA ADMINISTRATOR',
                            maxLines: 1,
                            softWrap: false,
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w400,
                              fontSize: 12 * scale,
                              height: 26 / 12,
                              letterSpacing: 1.68 * scale,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          );

          if (MediaQuery.of(context).viewInsets.bottom == 0) {
            return screen;
          }

          return SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: viewportConstraints.maxHeight,
              ),
              child: screen,
            ),
          );
        },
      ),
    );
  }
}
