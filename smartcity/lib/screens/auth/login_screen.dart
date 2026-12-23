import 'dart:ui';

import 'package:flutter/material.dart';
import '../admin/admin_dashboard.dart';
import '../authority/authority_dashboard.dart';
import '../user/user_dashboard.dart';
import 'register_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _emailController =
      TextEditingController();

  final TextEditingController _passwordController =
      TextEditingController();

  bool _obscurePassword = true;
  bool _rememberMe = true;

  String _selectedRole = 'User';

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  // ============================================================
  // LOGIN
  // ============================================================

  void _login() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    // ----------------------------------------------------------
    // USER LOGIN
    // ----------------------------------------------------------

    if (_selectedRole == 'User') {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const UserDashboard(),
        ),
      );
    }

    // ----------------------------------------------------------
    // AUTHORITY LOGIN
    // ----------------------------------------------------------

    else if (_selectedRole == 'Authority') {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const AuthorityDashboard(),
        ),
      );
    }

    // ----------------------------------------------------------
    // ADMIN LOGIN
    // ----------------------------------------------------------

    else if (_selectedRole == 'Admin') {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const AdminDashboard(),
        ),
      );
    }
  }

  // ============================================================
  // MESSAGE
  // ============================================================

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
        backgroundColor: const Color(0xFF123B70),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }

  // ============================================================
  // BUILD
  // ============================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF061A38),
              Color(0xFF082B57),
              Color(0xFF04152F),
            ],
          ),
        ),
        child: Stack(
          children: [
            // --------------------------------------------------
            // BACKGROUND GLOW
            // --------------------------------------------------

            _buildBackgroundGlow(
              top: -180,
              left: -120,
              size: 430,
              color: const Color(0xFF168BFF),
            ),

            _buildBackgroundGlow(
              top: 280,
              right: -170,
              size: 400,
              color: const Color(0xFF00C6FF),
            ),

            _buildBackgroundGlow(
              bottom: -180,
              left: 180,
              size: 400,
              color: const Color(0xFF0066CC),
            ),

            // --------------------------------------------------
            // CITY DECORATION
            // --------------------------------------------------

            const Positioned.fill(
              child: IgnorePointer(
                child: CustomPaint(
                  painter: CityPainter(),
                ),
              ),
            ),

            // --------------------------------------------------
            // CONTENT
            // --------------------------------------------------

            SafeArea(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final bool desktop =
                      constraints.maxWidth >= 900;

                  if (desktop) {
                    return _buildDesktopLayout();
                  }

                  return _buildMobileLayout();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ============================================================
  // BACKGROUND GLOW
  // ============================================================

  Widget _buildBackgroundGlow({
    double? top,
    double? bottom,
    double? left,
    double? right,
    required double size,
    required Color color,
  }) {
    return Positioned(
      top: top,
      bottom: bottom,
      left: left,
      right: right,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: color.withOpacity(0.10),
        ),
        child: BackdropFilter(
          filter: ImageFilter.blur(
            sigmaX: 80,
            sigmaY: 80,
          ),
          child: Container(
            color: Colors.transparent,
          ),
        ),
      ),
    );
  }

  // ============================================================
  // DESKTOP LAYOUT
  // ============================================================

  Widget _buildDesktopLayout() {
    return Row(
      children: [
        Expanded(
          flex: 11,
          child: _buildBrandingSection(),
        ),
        Expanded(
          flex: 10,
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(
                horizontal: 40,
                vertical: 35,
              ),
              child: _buildLoginCard(),
            ),
          ),
        ),
      ],
    );
  }

  // ============================================================
  // MOBILE LAYOUT
  // ============================================================

  Widget _buildMobileLayout() {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(
        horizontal: 22,
        vertical: 28,
      ),
      child: Column(
        children: [
          _buildMobileBranding(),

          const SizedBox(height: 30),

          _buildLoginCard(),

          const SizedBox(height: 30),

          _buildMobileFooter(),
        ],
      ),
    );
  }

  // ============================================================
  // BRANDING
  // ============================================================

  Widget _buildBrandingSection() {
    return Padding(
      padding: const EdgeInsets.only(
        left: 75,
        right: 35,
        top: 45,
        bottom: 45,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _buildLogo(),

          const SizedBox(height: 80),

          RichText(
            text: const TextSpan(
              children: [
                TextSpan(
                  text: 'Together for a\n',
                  style: TextStyle(
                    fontSize: 38,
                    height: 1.15,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
                TextSpan(
                  text: 'Better Tomorrow',
                  style: TextStyle(
                    fontSize: 40,
                    height: 1.15,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF24B8FF),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 22),

          Text(
            'Report civic issues, track progress\n'
            'and help build a cleaner, safer\n'
            'and smarter city.',
            style: TextStyle(
              fontSize: 17,
              height: 1.6,
              color: Colors.white.withOpacity(0.70),
            ),
          ),

          const SizedBox(height: 50),

          _buildFeature(
            icon: Icons.eco_outlined,
            title: 'Clean Environment',
            subtitle: 'Less pollution, greener tomorrow',
          ),

          const SizedBox(height: 20),

          _buildFeature(
            icon: Icons.shield_outlined,
            title: 'Safer Communities',
            subtitle: 'Report. Resolve. Stay Safe.',
          ),

          const SizedBox(height: 20),

          _buildFeature(
            icon: Icons.location_city_outlined,
            title: 'Smart Infrastructure',
            subtitle: 'Better services for a brighter future',
          ),
        ],
      ),
    );
  }

  Widget _buildMobileBranding() {
    return Column(
      children: [
        _buildLogo(),

        const SizedBox(height: 20),

        Text(
          'Cleaner • Safer • Smarter',
          style: TextStyle(
            color: Colors.white.withOpacity(0.65),
            fontSize: 12,
            letterSpacing: 2.5,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  // ============================================================
  // LOGO
  // ============================================================

  Widget _buildLogo() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 62,
          height: 62,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color(0xFF168BFF),
                Color(0xFF20C7FF),
              ],
            ),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF168BFF)
                    .withOpacity(0.35),
                blurRadius: 25,
                spreadRadius: 2,
              ),
            ],
          ),
          child: const Icon(
            Icons.location_city_rounded,
            color: Colors.white,
            size: 35,
          ),
        ),

        const SizedBox(width: 16),

        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            RichText(
              text: const TextSpan(
                children: [
                  TextSpan(
                    text: 'Smart',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                    ),
                  ),
                  TextSpan(
                    text: 'City',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF21B8FF),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 2),

            Text(
              'CLEANER • SAFER • SMARTER',
              style: TextStyle(
                fontSize: 8,
                letterSpacing: 2.1,
                fontWeight: FontWeight.w600,
                color: Colors.white.withOpacity(0.65),
              ),
            ),
          ],
        ),
      ],
    );
  }

  // ============================================================
  // FEATURES
  // ============================================================

  Widget _buildFeature({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Row(
      children: [
        Container(
          width: 54,
          height: 54,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white.withOpacity(0.07),
            border: Border.all(
              color: const Color(0xFF29AFFF)
                  .withOpacity(0.45),
            ),
          ),
          child: Icon(
            icon,
            color: const Color(0xFF8DDCFF),
            size: 26,
          ),
        ),

        const SizedBox(width: 16),

        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w700,
                fontSize: 15,
              ),
            ),

            const SizedBox(height: 4),

            Text(
              subtitle,
              style: TextStyle(
                color: Colors.white.withOpacity(0.55),
                fontSize: 12,
              ),
            ),
          ],
        ),
      ],
    );
  }

  // ============================================================
  // LOGIN CARD
  // ============================================================

  Widget _buildLoginCard() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(30),
      child: BackdropFilter(
        filter: ImageFilter.blur(
          sigmaX: 25,
          sigmaY: 25,
        ),
        child: Container(
          width: 500,
          padding: const EdgeInsets.all(34),
          decoration: BoxDecoration(
            color: const Color(0xFF102F58)
                .withOpacity(0.72),
            borderRadius: BorderRadius.circular(30),
            border: Border.all(
              color: const Color(0xFF48BFFF)
                  .withOpacity(0.45),
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.35),
                blurRadius: 45,
                offset: const Offset(0, 25),
              ),
            ],
          ),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                const Text(
                  'Welcome Back 👋',
                  style: TextStyle(
                    color: Color(0xFFB7D8F8),
                    fontSize: 17,
                    fontWeight: FontWeight.w500,
                  ),
                ),

                const SizedBox(height: 10),

                RichText(
                  text: const TextSpan(
                    children: [
                      TextSpan(
                        text: 'Login to\n',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 36,
                          height: 1.05,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      TextSpan(
                        text: 'Smart',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 36,
                          height: 1.05,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      TextSpan(
                        text: 'City',
                        style: TextStyle(
                          color: Color(0xFF20B8FF),
                          fontSize: 36,
                          height: 1.05,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 14),

                Text(
                  'Your city. Your voice. Our priority.',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.65),
                    fontSize: 14,
                  ),
                ),

                const SizedBox(height: 30),

                // ROLE SELECTOR
                _buildRoleSelector(),

                const SizedBox(height: 25),

                // EMAIL
                _buildInputLabel('Email address'),

                const SizedBox(height: 8),

                _buildEmailField(),

                const SizedBox(height: 18),

                // PASSWORD
                _buildInputLabel('Password'),

                const SizedBox(height: 8),

                _buildPasswordField(),

                const SizedBox(height: 13),

                // REMEMBER ME
                _buildRememberRow(),

                const SizedBox(height: 24),

                // LOGIN BUTTON
                _buildLoginButton(),

                const SizedBox(height: 26),

                // OR
                _buildOrDivider(),

                const SizedBox(height: 20),

                // GOOGLE
                _buildGoogleButton(),

                const SizedBox(height: 24),

                // REGISTER
                _buildRegisterRow(),

                const SizedBox(height: 8),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ============================================================
  // ROLE SELECTOR
  // ============================================================

  Widget _buildRoleSelector() {
    return Container(
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.15),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: Colors.white.withOpacity(0.08),
        ),
      ),
      child: Row(
        children: [
          _roleButton(
            'User',
            Icons.person_outline_rounded,
          ),

          _roleButton(
            'Authority',
            Icons.account_balance_outlined,
          ),

          _roleButton(
            'Admin',
            Icons.settings_outlined,
          ),
        ],
      ),
    );
  }

  Widget _roleButton(
    String title,
    IconData icon,
  ) {
    final bool selected = _selectedRole == title;

    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            _selectedRole = title;
          });
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          padding: const EdgeInsets.symmetric(
            vertical: 13,
            horizontal: 4,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(13),
            gradient: selected
                ? const LinearGradient(
                    colors: [
                      Color(0xFF1678FF),
                      Color(0xFF16B9FF),
                    ],
                  )
                : null,
            boxShadow: selected
                ? [
                    BoxShadow(
                      color: const Color(0xFF168BFF)
                          .withOpacity(0.25),
                      blurRadius: 15,
                    ),
                  ]
                : null,
          ),
          child: Column(
            children: [
              Icon(
                icon,
                color: selected
                    ? Colors.white
                    : Colors.white.withOpacity(0.55),
                size: 22,
              ),

              const SizedBox(height: 5),

              Text(
                title,
                style: TextStyle(
                  color: selected
                      ? Colors.white
                      : Colors.white.withOpacity(0.60),
                  fontSize: 11,
                  fontWeight: selected
                      ? FontWeight.w700
                      : FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ============================================================
  // INPUT LABEL
  // ============================================================

  Widget _buildInputLabel(String text) {
    return Text(
      text,
      style: TextStyle(
        color: Colors.white.withOpacity(0.80),
        fontSize: 13,
        fontWeight: FontWeight.w600,
      ),
    );
  }

  // ============================================================
  // EMAIL FIELD
  // ============================================================

  Widget _buildEmailField() {
    return TextFormField(
      controller: _emailController,
      keyboardType: TextInputType.emailAddress,
      style: const TextStyle(
        color: Colors.white,
        fontSize: 14,
      ),
      decoration: _inputDecoration(
        hint: 'Email address',
        icon: Icons.email_outlined,
      ),
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return 'Please enter your email';
        }

        if (!value.contains('@')) {
          return 'Please enter a valid email';
        }

        return null;
      },
    );
  }

  // ============================================================
  // PASSWORD FIELD
  // ============================================================

  Widget _buildPasswordField() {
    return TextFormField(
      controller: _passwordController,
      obscureText: _obscurePassword,
      style: const TextStyle(
        color: Colors.white,
        fontSize: 14,
      ),
      decoration: _inputDecoration(
        hint: 'Password',
        icon: Icons.lock_outline_rounded,
      ).copyWith(
        suffixIcon: IconButton(
          onPressed: () {
            setState(() {
              _obscurePassword = !_obscurePassword;
            });
          },
          icon: Icon(
            _obscurePassword
                ? Icons.visibility_off_outlined
                : Icons.visibility_outlined,
            color: Colors.white.withOpacity(0.55),
          ),
        ),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please enter your password';
        }

        if (value.length < 4) {
          return 'Password must contain at least 4 characters';
        }

        return null;
      },
    );
  }

  // ============================================================
  // INPUT DECORATION
  // ============================================================

  InputDecoration _inputDecoration({
    required String hint,
    required IconData icon,
  }) {
    return InputDecoration(
      hintText: hint,
      hintStyle: TextStyle(
        color: Colors.white.withOpacity(0.38),
        fontSize: 14,
      ),
      prefixIcon: Icon(
        icon,
        color: Colors.white.withOpacity(0.65),
        size: 22,
      ),
      filled: true,
      fillColor: Colors.white.withOpacity(0.07),
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 17,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(
          color: Colors.white.withOpacity(0.12),
        ),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(
          color: Colors.white.withOpacity(0.12),
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(
          color: Color(0xFF20B8FF),
          width: 1.4,
        ),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(
          color: Colors.redAccent,
        ),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(
          color: Colors.redAccent,
        ),
      ),
    );
  }

  // ============================================================
  // REMEMBER ME
  // ============================================================

  Widget _buildRememberRow() {
    return Row(
      children: [
        SizedBox(
          width: 24,
          height: 24,
          child: Checkbox(
            value: _rememberMe,
            activeColor: const Color(0xFF168BFF),
            checkColor: Colors.white,
            side: BorderSide(
              color: Colors.white.withOpacity(0.45),
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(5),
            ),
            onChanged: (value) {
              setState(() {
                _rememberMe = value ?? false;
              });
            },
          ),
        ),

        const SizedBox(width: 7),

        Text(
          'Remember me',
          style: TextStyle(
            color: Colors.white.withOpacity(0.65),
            fontSize: 12,
          ),
        ),

        const Spacer(),

        TextButton(
          onPressed: () {
            _showMessage(
              'Password recovery will be connected next.',
            );
          },
          style: TextButton.styleFrom(
            padding: EdgeInsets.zero,
          ),
          child: const Text(
            'Forgot password?',
            style: TextStyle(
              color: Color(0xFF19B8FF),
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }

  // ============================================================
  // LOGIN BUTTON
  // ============================================================

  Widget _buildLoginButton() {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(17),
          gradient: const LinearGradient(
            colors: [
              Color(0xFF1678FF),
              Color(0xFF18C3FF),
            ],
          ),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF168BFF)
                  .withOpacity(0.35),
              blurRadius: 22,
              offset: const Offset(0, 9),
            ),
          ],
        ),
        child: ElevatedButton(
          onPressed: _login,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.transparent,
            foregroundColor: Colors.white,
            shadowColor: Colors.transparent,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(17),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              Text(
                'Login',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                ),
              ),

              SizedBox(width: 12),

              Icon(
                Icons.arrow_forward_rounded,
                size: 21,
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ============================================================
  // OR DIVIDER
  // ============================================================

  Widget _buildOrDivider() {
    return Row(
      children: [
        Expanded(
          child: Divider(
            color: Colors.white.withOpacity(0.15),
          ),
        ),

        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 15,
          ),
          child: Text(
            'OR',
            style: TextStyle(
              color: Colors.white.withOpacity(0.45),
              fontSize: 11,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),

        Expanded(
          child: Divider(
            color: Colors.white.withOpacity(0.15),
          ),
        ),
      ],
    );
  }

  // ============================================================
  // GOOGLE BUTTON
  // ============================================================

  Widget _buildGoogleButton() {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: OutlinedButton(
        onPressed: () {
          _showMessage(
            'Google authentication will be connected later.',
          );
        },
        style: OutlinedButton.styleFrom(
          foregroundColor: Colors.white,
          side: BorderSide(
            color: Colors.white.withOpacity(0.30),
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 22,
              height: 22,
              alignment: Alignment.center,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white,
              ),
              child: const Text(
                'G',
                style: TextStyle(
                  color: Color(0xFF4285F4),
                  fontWeight: FontWeight.w900,
                  fontSize: 14,
                ),
              ),
            ),

            const SizedBox(width: 11),

            const Text(
              'Continue with Google',
              style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 13,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ============================================================
  // REGISTER
  // ============================================================

  Widget _buildRegisterRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          "Don't have an account?",
          style: TextStyle(
            color: Colors.white.withOpacity(0.55),
            fontSize: 12,
          ),
        ),

        TextButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) =>
                    const RegisterScreen(),
              ),
            );
          },
          style: TextButton.styleFrom(
            padding: const EdgeInsets.only(left: 5),
          ),
          child: const Text(
            'Create Account',
            style: TextStyle(
              color: Color(0xFF20B8FF),
              fontWeight: FontWeight.w700,
              fontSize: 12,
            ),
          ),
        ),
      ],
    );
  }

  // ============================================================
  // MOBILE FOOTER
  // ============================================================

  Widget _buildMobileFooter() {
    return Text(
      'Smart Cities Start With You',
      style: TextStyle(
        color: Colors.white.withOpacity(0.35),
        fontSize: 11,
        letterSpacing: 1.5,
      ),
    );
  }
}

// ============================================================
// CITY BACKGROUND PAINTER
// ============================================================

class CityPainter extends CustomPainter {
  const CityPainter();

  @override
  void paint(
    Canvas canvas,
    Size size,
  ) {
    final paint = Paint()
      ..style = PaintingStyle.fill;

    final double baseY = size.height * 0.92;

    final buildings = [
      Rect.fromLTWH(
        size.width * 0.00,
        baseY - 85,
        size.width * 0.08,
        85,
      ),
      Rect.fromLTWH(
        size.width * 0.08,
        baseY - 140,
        size.width * 0.07,
        140,
      ),
      Rect.fromLTWH(
        size.width * 0.15,
        baseY - 70,
        size.width * 0.08,
        70,
      ),
      Rect.fromLTWH(
        size.width * 0.23,
        baseY - 180,
        size.width * 0.08,
        180,
      ),
      Rect.fromLTWH(
        size.width * 0.31,
        baseY - 110,
        size.width * 0.07,
        110,
      ),
      Rect.fromLTWH(
        size.width * 0.38,
        baseY - 220,
        size.width * 0.09,
        220,
      ),
      Rect.fromLTWH(
        size.width * 0.47,
        baseY - 125,
        size.width * 0.07,
        125,
      ),
      Rect.fromLTWH(
        size.width * 0.54,
        baseY - 165,
        size.width * 0.08,
        165,
      ),
      Rect.fromLTWH(
        size.width * 0.62,
        baseY - 95,
        size.width * 0.07,
        95,
      ),
      Rect.fromLTWH(
        size.width * 0.69,
        baseY - 200,
        size.width * 0.08,
        200,
      ),
      Rect.fromLTWH(
        size.width * 0.77,
        baseY - 130,
        size.width * 0.07,
        130,
      ),
      Rect.fromLTWH(
        size.width * 0.84,
        baseY - 175,
        size.width * 0.08,
        175,
      ),
      Rect.fromLTWH(
        size.width * 0.92,
        baseY - 105,
        size.width * 0.08,
        105,
      ),
    ];

    paint.color =
        const Color(0xFF0A315C).withOpacity(0.45);

    for (final building in buildings) {
      canvas.drawRect(building, paint);

      paint.color =
          const Color(0xFF35BFFF).withOpacity(0.16);

      final int rows =
          (building.height / 25).floor();

      final int columns =
          (building.width / 18).floor();

      for (int row = 0; row < rows; row++) {
        for (int column = 0;
            column < columns;
            column++) {
          final double x =
              building.left + 6 + column * 18;

          final double y =
              building.top + 10 + row * 25;

          canvas.drawRect(
            Rect.fromLTWH(
              x,
              y,
              5,
              7,
            ),
            paint,
          );
        }
      }
    }

    paint.color =
        const Color(0xFF168BFF).withOpacity(0.18);

    canvas.drawRect(
      Rect.fromLTWH(
        0,
        baseY,
        size.width,
        2,
      ),
      paint,
    );
  }

  @override
  bool shouldRepaint(
    covariant CustomPainter oldDelegate,
  ) {
    return false;
  }
}