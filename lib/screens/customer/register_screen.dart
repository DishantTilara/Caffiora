import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'login_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _mobileController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;
  bool _agreeToTerms = false;
  bool _showErrors = false;

  String? _nameError;
  String? _emailError;
  String? _mobileError;
  String? _passwordError;
  String? _confirmPasswordError;
  String? _termsError;

  static const _background = MaterialColor(0xFFF3E9D8, {});
  static const _brown = MaterialColor(0xFF3B2418, {});
  static const _errorRed = MaterialColor(0xFFD32F2F, {});

  @override
  void initState() {
    super.initState();
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
    for (final controller in [
      _nameController,
      _emailController,
      _mobileController,
      _passwordController,
      _confirmPasswordController,
    ]) {
      controller.addListener(_refreshErrors);
    }
  }

  void _refreshErrors() {
    if (_showErrors && mounted) {
      setState(_checkFields);
    }
  }

  void _checkFields() {
    final name = _nameController.text.trim();
    final email = _emailController.text.trim();
    final mobile = _mobileController.text.trim();
    final password = _passwordController.text;
    final confirm = _confirmPasswordController.text;

    _nameError = name.isEmpty ? 'Full name is required' : null;
    _emailError = email.isEmpty
        ? 'Email address is required'
        : !RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(email)
            ? 'Enter a valid email address'
            : null;
    _mobileError = mobile.isEmpty
        ? 'Mobile number is required'
        : !RegExp(r'^\d{10}$').hasMatch(mobile)
            ? 'Enter a valid 10-digit mobile number'
            : null;
    _passwordError = password.isEmpty
        ? 'Password is required'
        : password.length < 8
            ? 'Password must be at least 8 characters'
            : null;
    _confirmPasswordError = confirm.isEmpty
        ? 'Please confirm your password'
        : confirm != password
            ? 'Passwords do not match'
            : null;
    _termsError = _agreeToTerms ? null : 'Please accept Terms & Conditions';
  }

  void _validateRegistration() {
    FocusScope.of(context).unfocus();
    setState(() {
      _showErrors = true;
      _checkFields();
    });

    if (_nameError != null ||
        _emailError != null ||
        _mobileError != null ||
        _passwordError != null ||
        _confirmPasswordError != null ||
        _termsError != null) {
      return;
    }

    // CIE-2 demo only: no real account is saved.
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Account created successfully!'),
        content: const Text(
          'This is a demo registration. To log in, use:\n\n'
          'Email: customer@caffiora.com\n'
          'Password: Customer@123',
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const LoginScreen()),
              );
            },
            child: const Text('Go to Login'),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _mobileController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  InputDecoration _fieldDecoration({
    required String hint,
    required IconData icon,
    required double scale,
    String? error,
    Widget? suffixIcon,
  }) {
    return InputDecoration(
      filled: true,
      fillColor: Colors.white,
      hintText: hint,
      hintStyle: TextStyle(
        fontFamily: 'Poppins',
        fontWeight: FontWeight.w400,
        fontSize: 15 * scale,
        height: 26 / 15,
        letterSpacing: 2.1 * scale,
        color: const MaterialColor(0x8C000000, {}),
      ),
      prefixIcon: Icon(icon, size: 28 * scale, color: Colors.black),
      suffixIcon: suffixIcon,
      contentPadding: EdgeInsets.symmetric(vertical: 12 * scale),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8 * scale),
        borderSide: BorderSide(
          color: error == null ? Colors.black : _errorRed,
          width: error == null ? 0.6 * scale : 1.2 * scale,
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8 * scale),
        borderSide: BorderSide(
          color: error == null ? _brown : _errorRed,
          width: 1.2 * scale,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: _background,
      body: LayoutBuilder(
        builder: (context, viewport) {
          // Keep the original 390px Figma coordinates when no errors exist.
          // Error messages add vertical space rather than covering the next field.
          final scale = viewport.maxWidth / 390;
          final errorSpace = 23.0 * scale;
          final nameShift = _nameError == null ? 0.0 : errorSpace;
          final emailShift = _emailError == null ? 0.0 : errorSpace;
          final mobileShift = _mobileError == null ? 0.0 : errorSpace;
          final passwordShift = _passwordError == null ? 0.0 : errorSpace;
          final confirmShift = _confirmPasswordError == null ? 0.0 : errorSpace;
          final termsShift = _termsError == null ? 0.0 : errorSpace;
          final afterName = nameShift;
          final afterEmail = afterName + emailShift;
          final afterMobile = afterEmail + mobileShift;
          final afterPassword = afterMobile + passwordShift;
          final afterConfirm = afterPassword + confirmShift;
          final afterTerms = afterConfirm + termsShift;
          final designHeight = 844.0 * scale;
          final contentHeight = designHeight + afterTerms;

          final fieldStyle = TextStyle(
            fontFamily: 'Poppins',
            fontWeight: FontWeight.w400,
            fontSize: 15 * scale,
            height: 26 / 15,
            letterSpacing: 1.5 * scale,
            color: Colors.black,
          );

          Widget errorText(String? message, double top) {
            if (message == null) return const SizedBox.shrink();
            return Positioned(
              left: 39 * scale,
              top: top,
              width: 315 * scale,
              height: 19 * scale,
              child: Text(
                message,
                maxLines: 1,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 11 * scale,
                  fontWeight: FontWeight.w500,
                  color: _errorRed,
                ),
              ),
            );
          }

          Widget inputField({
            required double top,
            required TextEditingController controller,
            required String hint,
            required IconData icon,
            required String? error,
            TextInputType? keyboardType,
            TextCapitalization capitalization = TextCapitalization.none,
            TextInputAction action = TextInputAction.next,
            bool obscure = false,
            Widget? suffixIcon,
            List<TextInputFormatter>? formatters,
          }) {
            return Positioned(
              left: 34 * scale,
              top: top,
              width: 324 * scale,
              height: 50 * scale,
              child: TextField(
                controller: controller,
                keyboardType: keyboardType,
                textCapitalization: capitalization,
                textInputAction: action,
                inputFormatters: formatters,
                obscureText: obscure,
                style: fieldStyle,
                decoration: _fieldDecoration(
                  hint: hint,
                  icon: icon,
                  scale: scale,
                  error: error,
                  suffixIcon: suffixIcon,
                ),
              ),
            );
          }

          return SingleChildScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            child: SizedBox(
              width: viewport.maxWidth,
              height: contentHeight < viewport.maxHeight
                  ? viewport.maxHeight
                  : contentHeight,
              child: Stack(
                children: [
                  Positioned(
                    left: 0,
                    top: 80 * scale,
                    width: 390 * scale,
                    height: 65 * scale,
                    child: Text(
                      'CAFFIORA',
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      style: TextStyle(
                        fontFamily: 'Cormorant Garamond',
                        fontWeight: FontWeight.w600,
                        fontSize: 52 * scale,
                        height: 63 / 52,
                        letterSpacing: 4.16 * scale,
                        color: _brown,
                      ),
                    ),
                  ),
                  Positioned(
                    left: 84 * scale,
                    top: 145 * scale,
                    width: 213 * scale,
                    height: 21 * scale,
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        'Crafted With Distinction',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w500,
                          fontSize: 14 * scale,
                          letterSpacing: 1.96 * scale,
                          color: const MaterialColor(0xFF8C7460, {}),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    left: 34 * scale,
                    top: 203 * scale,
                    width: 322 * scale,
                    height: 44 * scale,
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        'Create Your Account',
                        style: TextStyle(
                          fontFamily: 'Playfair Display',
                          fontWeight: FontWeight.w700,
                          fontSize: 27 * scale,
                          letterSpacing: 3.78 * scale,
                          color: const MaterialColor(0xFF2E1E16, {}),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    left: 35 * scale,
                    top: 247 * scale,
                    width: 320 * scale,
                    height: 52 * scale,
                    child: Text(
                      'Join CAFFIORA and start your\npremium coffee experience.',
                      textAlign: TextAlign.center,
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
                  inputField(
                    top: 336 * scale,
                    controller: _nameController,
                    hint: 'Full Name',
                    icon: Icons.person_outline,
                    error: _nameError,
                    capitalization: TextCapitalization.words,
                  ),
                  errorText(_nameError, 387 * scale),
                  inputField(
                    top: 397 * scale + afterName,
                    controller: _emailController,
                    hint: 'Email Address',
                    icon: Icons.email_outlined,
                    error: _emailError,
                    keyboardType: TextInputType.emailAddress,
                  ),
                  errorText(_emailError, 448 * scale + afterName),
                  inputField(
                    top: 458 * scale + afterEmail,
                    controller: _mobileController,
                    hint: 'Mobile Number',
                    icon: Icons.phone_outlined,
                    error: _mobileError,
                    keyboardType: TextInputType.phone,
                    formatters: [
                      FilteringTextInputFormatter.digitsOnly,
                      LengthLimitingTextInputFormatter(10),
                    ],
                  ),
                  errorText(_mobileError, 509 * scale + afterEmail),
                  inputField(
                    top: 519 * scale + afterMobile,
                    controller: _passwordController,
                    hint: 'Password',
                    icon: Icons.lock_outline,
                    error: _passwordError,
                    obscure: _obscurePassword,
                    suffixIcon: IconButton(
                      padding: EdgeInsets.zero,
                      onPressed: () => setState(
                        () => _obscurePassword = !_obscurePassword,
                      ),
                      icon: Icon(
                        _obscurePassword
                            ? Icons.visibility_outlined
                            : Icons.visibility_off_outlined,
                        size: 24 * scale,
                        color: Colors.black,
                      ),
                    ),
                  ),
                  errorText(_passwordError, 570 * scale + afterMobile),
                  inputField(
                    top: 580 * scale + afterPassword,
                    controller: _confirmPasswordController,
                    hint: 'Confirm Password',
                    icon: Icons.lock_outline,
                    error: _confirmPasswordError,
                    obscure: _obscureConfirmPassword,
                    action: TextInputAction.done,
                    suffixIcon: IconButton(
                      padding: EdgeInsets.zero,
                      onPressed: () => setState(
                        () => _obscureConfirmPassword = !_obscureConfirmPassword,
                      ),
                      icon: Icon(
                        _obscureConfirmPassword
                            ? Icons.visibility_outlined
                            : Icons.visibility_off_outlined,
                        size: 24 * scale,
                        color: Colors.black,
                      ),
                    ),
                  ),
                  errorText(_confirmPasswordError, 631 * scale + afterPassword),
                  Positioned(
                    left: 36 * scale,
                    top: 641 * scale + afterConfirm,
                    width: 20 * scale,
                    height: 20 * scale,
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () => setState(() {
                        _agreeToTerms = !_agreeToTerms;
                        if (_showErrors) _checkFields();
                      }),
                      child: Container(
                        decoration: BoxDecoration(
                          color: _agreeToTerms ? _brown : Colors.transparent,
                          border: Border.all(
                            color: _termsError == null ? Colors.black : _errorRed,
                            width: 0.7 * scale,
                          ),
                          borderRadius: BorderRadius.circular(6 * scale),
                        ),
                        child: _agreeToTerms
                            ? Icon(Icons.check, size: 14 * scale, color: Colors.white)
                            : null,
                      ),
                    ),
                  ),
                  Positioned(
                    left: 65 * scale,
                    top: 642 * scale + afterConfirm,
                    width: 285 * scale,
                    height: 18 * scale,
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.centerLeft,
                      child: RichText(
                        maxLines: 1,
                        text: TextSpan(
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 9 * scale,
                            color: Colors.black,
                          ),
                          children: [
                            const TextSpan(text: 'I agree to the  '),
                            TextSpan(
                              text: 'Terms & Conditions',
                              style: TextStyle(
                                fontWeight: FontWeight.w500,
                                fontSize: 10 * scale,
                              ),
                            ),
                            const TextSpan(text: '   and   '),
                            TextSpan(
                              text: 'Privacy Policy.',
                              style: TextStyle(
                                fontWeight: FontWeight.w500,
                                fontSize: 10 * scale,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  errorText(_termsError, 663 * scale + afterConfirm),
                  Positioned(
                    left: 41 * scale,
                    top: 674 * scale + afterTerms,
                    width: 308 * scale,
                    height: 50 * scale,
                    child: GestureDetector(
                      onTap: _validateRegistration,
                      child: Container(
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: _brown,
                          border: Border.all(color: Colors.black, width: 0.6 * scale),
                          borderRadius: BorderRadius.circular(8 * scale),
                        ),
                        child: Text(
                          'Create Account',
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
                  Positioned(
                    left: 62 * scale,
                    top: 750 * scale + afterTerms,
                    width: 95 * scale,
                    height: 1 * scale,
                    child: Container(color: const MaterialColor(0xFFD5C6B5, {})),
                  ),
                  Positioned(
                    left: 175 * scale,
                    top: 740 * scale + afterTerms,
                    width: 40 * scale,
                    height: 21 * scale,
                    child: Text(
                      'OR',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w500,
                        fontSize: 14 * scale,
                        letterSpacing: 1.12 * scale,
                        color: const MaterialColor(0xFFA08975, {}),
                      ),
                    ),
                  ),
                  Positioned(
                    left: 233 * scale,
                    top: 750 * scale + afterTerms,
                    width: 95 * scale,
                    height: 1 * scale,
                    child: Container(color: const MaterialColor(0xFFD5C6B5, {})),
                  ),
                  Positioned(
                    left: 75 * scale,
                    top: 800 * scale + afterTerms,
                    width: 240 * scale,
                    height: 20 * scale,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Already have an Account?',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w300,
                            fontSize: 9 * scale,
                            letterSpacing: 0.72 * scale,
                            color: Colors.black,
                          ),
                        ),
                        SizedBox(width: 5 * scale),
                        GestureDetector(
                          behavior: HitTestBehavior.opaque,
                          onTap: () => Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(builder: (_) => const LoginScreen()),
                          ),
                          child: Text(
                            'Login',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w600,
                              fontSize: 10 * scale,
                              letterSpacing: 0.8 * scale,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
