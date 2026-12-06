import 'package:flutter/material.dart';
import '../auth/login_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _controller;

  late Animation<double> _logoScale;
  late Animation<double> _outerBorderScale;
  late Animation<double> _outerBorderOpacity;
  late Animation<double> _taglineOpacity;
  late Animation<Offset> _taglinePosition;
  late Animation<double> _contentOpacity;

  bool _showAnimation = false;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 4000),
    );

    // LOGO SCALE ANIMATION
    _logoScale = Tween<double>(begin: 0.65, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.05, 0.55, curve: Curves.easeOutCubic),
      ),
    );

    // OUTER BORDER EXPANSION
    _outerBorderScale = Tween<double>(begin: 0.85, end: 1.25).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.45, curve: Curves.easeOut),
      ),
    );

    _outerBorderOpacity = Tween<double>(begin: 0.65, end: 0.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.50, curve: Curves.easeOut),
      ),
    );

    // TAGLINE FADE ANIMATION
    _taglineOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.35, 0.70, curve: Curves.easeIn),
      ),
    );

    // TAGLINE MOVEMENT
    _taglinePosition =
        Tween<Offset>(begin: const Offset(0, 0.15), end: Offset.zero).animate(
          CurvedAnimation(
            parent: _controller,
            curve: const Interval(0.35, 0.70, curve: Curves.easeOut),
          ),
        );

    // LOGO + TAGLINE DISAPPEAR ANIMATION
    _contentOpacity = Tween<double>(begin: 1.0, end: 0.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.78, 1.0, curve: Curves.easeInOut),
      ),
    );

    // NAVIGATE AFTER 2 SECOND GRADIENT HOLD
    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed && mounted) {
        _navigateToLogin();
      }
    });

    // START SPLASH SEQUENCE
    _startSplashSequence();
  }

  // 2 SEC INITIAL GRADIENT + 4 SEC ANIMATION
  Future<void> _startSplashSequence() async {
    await Future.delayed(const Duration(seconds: 2));

    if (!mounted) return;

    setState(() {
      _showAnimation = true;
    });

    _controller.forward();
  }

  // 2 SEC GRADIENT HOLD AFTER ANIMATION
  Future<void> _navigateToLogin() async {
    await Future.delayed(const Duration(seconds: 2));

    if (!mounted) return;

    Navigator.of(
      context,
    ).pushReplacement(MaterialPageRoute(builder: (_) => const LoginScreen()));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final double logoSize = (screenWidth * 0.46).roundToDouble();

    return Scaffold(
      backgroundColor: const Color(0xFF032652),
      body: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return Container(
            width: double.infinity,
            height: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0xFF032652), Color(0xFF013F81)],
              ),
            ),

            // ANIMATION ONLY AFTER INITIAL 2 SECONDS
            child: _showAnimation
                ? Stack(
                    alignment: Alignment.center,
                    children: [
                      // LOGO ANIMATION
                      Opacity(
                        opacity: _contentOpacity.value,
                        child: RepaintBoundary(
                          child: Transform.scale(
                            scale: _logoScale.value,
                            alignment: Alignment.center,
                            transformHitTests: false,
                            child: SizedBox(
                              width: logoSize,
                              height: logoSize,
                              child: Stack(
                                alignment: Alignment.center,
                                children: [
                                  // EXPANDING OUTER BORDER
                                  Opacity(
                                    opacity: _outerBorderOpacity.value,
                                    child: Transform.scale(
                                      scale: _outerBorderScale.value,
                                      child: Container(
                                        width: logoSize,
                                        height: logoSize,
                                        decoration: BoxDecoration(
                                          border: Border.all(
                                            color: const Color(0xFF8AB4D8),
                                            width: 7,
                                          ),
                                          boxShadow: [
                                            BoxShadow(
                                              color: const Color(
                                                0xFF8AB4D8,
                                              ).withValues(alpha: 0.35),
                                              blurRadius: 18,
                                              spreadRadius: 3,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),

                                  // MAIN LOGO
                                  CustomPaint(
                                    size: Size(logoSize, logoSize),
                                    painter: const SplashLogoPainter(),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),

                      // TAGLINE ANIMATION
                      Positioned(
                        bottom: screenHeight * 0.055,
                        child: Opacity(
                          opacity:
                              _taglineOpacity.value * _contentOpacity.value,
                          child: SlideTransition(
                            position: _taglinePosition,
                            child: const Column(
                              children: [
                                Text(
                                  'We understand',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 26,
                                    fontWeight: FontWeight.w500,
                                    height: 1.2,
                                  ),
                                ),
                                Text(
                                  'your work',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 26,
                                    fontWeight: FontWeight.w500,
                                    height: 1.2,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  )
                : null,
          );
        },
      ),
    );
  }
}

// ========================================
// CUSTOM LOGO PAINTER
// ========================================

class SplashLogoPainter extends CustomPainter {
  const SplashLogoPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final double s = size.width;

    // WHITE BACKGROUND
    final whitePaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    canvas.drawRect(Rect.fromLTWH(0, 0, s, s), whitePaint);

    // RED LOGO
    final redPaint = Paint()
      ..color = const Color(0xFFE4002B)
      ..style = PaintingStyle.fill;

    final double margin = s * 0.105;
    final double thickness = s * 0.165;
    final double cornerLength = s * 0.36;

    // TOP LEFT
    canvas.drawRect(
      Rect.fromLTWH(margin, margin, cornerLength, thickness),
      redPaint,
    );
    canvas.drawRect(
      Rect.fromLTWH(margin, margin, thickness, cornerLength),
      redPaint,
    );

    // TOP RIGHT
    canvas.drawRect(
      Rect.fromLTWH(s - margin - cornerLength, margin, cornerLength, thickness),
      redPaint,
    );
    canvas.drawRect(
      Rect.fromLTWH(s - margin - thickness, margin, thickness, cornerLength),
      redPaint,
    );

    // BOTTOM LEFT
    canvas.drawRect(
      Rect.fromLTWH(margin, s - margin - thickness, cornerLength, thickness),
      redPaint,
    );
    canvas.drawRect(
      Rect.fromLTWH(margin, s - margin - cornerLength, thickness, cornerLength),
      redPaint,
    );

    // BOTTOM RIGHT
    canvas.drawRect(
      Rect.fromLTWH(
        s - margin - cornerLength,
        s - margin - thickness,
        cornerLength,
        thickness,
      ),
      redPaint,
    );
    canvas.drawRect(
      Rect.fromLTWH(
        s - margin - thickness,
        s - margin - cornerLength,
        thickness,
        cornerLength,
      ),
      redPaint,
    );

    // CENTER BLUE SQUARE
    final bluePaint = Paint()
      ..color = const Color(0xFF07518B)
      ..style = PaintingStyle.fill;

    final double centerSize = s * 0.245;

    canvas.drawRect(
      Rect.fromCenter(
        center: Offset(s / 2, s / 2),
        width: centerSize,
        height: centerSize,
      ),
      bluePaint,
    );
  }

  @override
  bool shouldRepaint(covariant SplashLogoPainter oldDelegate) => false;
}
