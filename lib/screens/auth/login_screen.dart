import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  static const Color blue = Color(0xFF2146CC);
  static const Color purple = Color(0xFF7955E8);
  static const Color textColor = Color(0xFF151A2B);
  static const Color background = Color(0xFFF3F3FC);

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        systemNavigationBarColor: background,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    return Stack(
                      children: [
                        // Background decoration
                        Positioned(
                          top: -40,
                          right: -100,
                          child: Container(
                            height: 330,
                            width: 300,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(150),
                              gradient: LinearGradient(
                                colors: [
                                  Color(0xFFEDEDF9),
                                  Colors.white.withOpacity(0.1),
                                ],
                                begin: Alignment.topRight,
                                end: Alignment.bottomLeft,
                              ),
                            ),
                          ),
                        ),

                        // Main content
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 23),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(height: 48),

                              // Temporary HDFC logo
                              Row(
                                children: [
                                  Container(
                                    height: 27,
                                    width: 27,
                                    decoration: BoxDecoration(
                                      border: Border.all(
                                        color: Colors.red,
                                        width: 5,
                                      ),
                                    ),
                                    child: Center(
                                      child: Container(
                                        height: 11,
                                        width: 11,
                                        color: blue,
                                      ),
                                    ),
                                  ),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 3,
                                    ),
                                    color: const Color(0xFF07518D),
                                    child: const Text(
                                      'HDFC BANK',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 19,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ],
                              ),

                              const SizedBox(height: 62),

                              // Greeting
                              const Text(
                                'Hello,',
                                style: TextStyle(
                                  fontSize: 27,
                                  fontWeight: FontWeight.w700,
                                  color: textColor,
                                ),
                              ),

                              const Text(
                                'Deepak Shinde',
                                style: TextStyle(
                                  fontSize: 27,
                                  fontWeight: FontWeight.w700,
                                  color: textColor,
                                ),
                              ),

                              const SizedBox(height: 12),

                              // Customer ID
                              Row(
                                children: [
                                  const Text(
                                    'Cust ID •••• 4568',
                                    style: TextStyle(
                                      fontSize: 16,
                                      color: textColor,
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  const Icon(
                                    Icons.keyboard_arrow_down,
                                    size: 23,
                                  ),
                                ],
                              ),

                              const Spacer(),

                              // Scan & Pay
                              Center(
                                child: Container(
                                  height: 145,
                                  width: 145,
                                  decoration: const BoxDecoration(
                                    color: Color(0xFFF0F0FC),
                                    shape: BoxShape.circle,
                                  ),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      const Icon(
                                        Icons.qr_code_scanner_rounded,
                                        size: 55,
                                        color: purple,
                                      ),
                                      const SizedBox(height: 7),
                                      const Text(
                                        'Scan & Pay',
                                        style: TextStyle(
                                          fontSize: 15,
                                          color: textColor,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),

                              // Curved wave
                              SizedBox(
                                height: 55,
                                width: double.infinity,
                                child: CustomPaint(painter: WavePainter()),
                              ),

                              const Spacer(),

                              // Fingerprint button
                              SizedBox(
                                height: 59,
                                width: double.infinity,
                                child: ElevatedButton(
                                  onPressed: () {},
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: blue,
                                    foregroundColor: Colors.white,
                                    elevation: 0,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(14),
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: const [
                                      Text(
                                        'Login using Fingerprint',
                                        style: TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),
                                      SizedBox(width: 12),
                                      Icon(Icons.fingerprint, size: 35),
                                    ],
                                  ),
                                ),
                              ),

                              const SizedBox(height: 20),

                              // Login options
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: const [
                                  Text(
                                    'Or, login with mPIN',
                                    style: TextStyle(fontSize: 16, color: blue),
                                  ),
                                  Text(
                                    'Forgot mPIN?',
                                    style: TextStyle(fontSize: 16, color: blue),
                                  ),
                                ],
                              ),

                              const Spacer(),
                            ],
                          ),
                        ),

                        // Bottom background
                        Positioned(
                          bottom: 0,
                          left: 0,
                          right: 0,
                          child: Container(
                            height: 75,
                            decoration: const BoxDecoration(
                              color: background,
                              border: Border(
                                top: BorderSide(color: Color(0xFFECECF5)),
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: const [
                                BottomOption(
                                  icon: Icons.calendar_month_outlined,
                                  label: 'Maintenance',
                                ),
                                BottomOption(
                                  icon: Icons.chat_bubble_outline,
                                  label: 'Reach us',
                                ),
                                BottomOption(
                                  icon: Icons.scatter_plot_outlined,
                                  label: 'More',
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class BottomOption extends StatelessWidget {
  final IconData icon;
  final String label;

  const BottomOption({super.key, required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 21, color: const Color(0xFF151A2B)),
        const SizedBox(width: 8),
        Text(
          label,
          style: const TextStyle(fontSize: 14, color: Color(0xFF151A2B)),
        ),
      ],
    );
  }
}

class WavePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final path = Path();

    path.moveTo(0, 0);

    path.cubicTo(
      size.width * 0.25,
      0,
      size.width * 0.32,
      size.height,
      size.width * 0.50,
      size.height,
    );

    path.cubicTo(
      size.width * 0.68,
      size.height,
      size.width * 0.75,
      0,
      size.width,
      0,
    );

    final paint = Paint()
      ..shader = const LinearGradient(
        colors: [Colors.red, Colors.purple, Colors.black],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height))
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
