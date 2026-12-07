import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CustomerAccount {
  final String name;
  final String id;

  const CustomerAccount({
    required this.name,
    required this.id,
  });
}

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final List<CustomerAccount> accounts = [
    const CustomerAccount(name: '', id: '7904'),
    const CustomerAccount(name: 'YOGESH SHARMA', id: '8675'),
  ];

  int selectedIndex = 0;

  CustomerAccount get selectedAccount => accounts[selectedIndex];

  Future<void> openCustomerSelection() async {
    final result = await Navigator.push<int>(
      context,
      MaterialPageRoute(
        builder: (_) => SwitchCustomerIdScreen(
          accounts: accounts,
          selectedIndex: selectedIndex,
        ),
      ),
    );

    if (result != null && mounted) {
      setState(() {
        selectedIndex = result;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        systemNavigationBarColor: Colors.black,
        systemNavigationBarIconBrightness: Brightness.light,
      ),
      child: Scaffold(
        body: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final width = constraints.maxWidth;
              final height = constraints.maxHeight;

              return Stack(
                clipBehavior: Clip.hardEdge,
                children: [

                  // BACKGROUND
                  Positioned.fill(
                    child: Image.asset(
                      'assets/images/login_bg.png',
                      fit: BoxFit.cover,
                    ),
                  ),

                  // HDFC LOGO
                  Positioned(
                    top: height * 0.035,
                    left: width * 0.055,
                    child: SvgPicture.asset(
                      'assets/images/hdfc_bank_logo.svg',
                      width: width * 0.29,
                      fit: BoxFit.contain,
                    ),
                  ),

                  // HELLO
                  Positioned(
                    top: height * 0.155,
                    left: width * 0.065,
                    child: const Text(
                      'Hello,',
                      style: TextStyle(
                        fontFamily: 'Archivo',
                        fontSize: 23,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF101828),
                      ),
                    ),
                  ),

                  // NOTIFICATION BELL
                  Positioned(
                    top: height * 0.163,
                    right: width * 0.075,
                    child: Image.asset(
                      'assets/images/bell.png',
                      width: 43,
                      height: 43,
                      fit: BoxFit.contain,
                    ),
                  ),

                  // CUSTOMER ID
                  Positioned(
                    top: height * 0.245,
                    left: width * 0.065,
                    child: GestureDetector(
                      onTap: openCustomerSelection,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'Cust ID *****${selectedAccount.id}',
                            style: const TextStyle(
                              fontFamily: 'Inter',
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                              color: Color(0xFF344054),
                            ),
                          ),
                          const SizedBox(width: 6),
                          const Icon(
                            Icons.keyboard_arrow_down,
                            size: 19,
                            color: Color(0xFF344054),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // CURVE BELOW QR
                  Positioned(
                    top: height * 0.485,
                    left: 0,
                    right: 0,
                    child: Image.asset(
                      'assets/images/below_qr.png',
                      width: width,
                      fit: BoxFit.fitWidth,
                      alignment: Alignment.topCenter,
                    ),
                  ),

                  // QR CIRCLE
                  Positioned(
                    top: height * 0.375,
                    left: 0,
                    right: 0,
                    child: Center(
                      child: Container(
                        width: width * 0.35,
                        height: width * 0.35,
                        decoration: BoxDecoration(
                          color: const Color(0xFFEFF0FF)
                              .withOpacity(0.70),
                          shape: BoxShape.circle,
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            CustomPaint(
                              size: const Size(48, 48),
                              painter: QRIconPainter(),
                            ),
                            const SizedBox(height: 9),
                            const Text(
                              'Scan QR',
                              style: TextStyle(
                                fontFamily: 'Inter',
                                fontSize: 12,
                                fontWeight: FontWeight.w400,
                                color: Color(0xFF344054),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  // FINGERPRINT BUTTON
                  Positioned(
                    top: height * 0.715,
                    left: width * 0.055,
                    right: width * 0.055,
                    child: SizedBox(
                      height: 48,
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF123FE5),
                          foregroundColor: Colors.white,
                          elevation: 0,
                          padding: EdgeInsets.zero,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: const [
                            Text(
                              'Login with Fingerprint',
                              style: TextStyle(
                                fontFamily: 'Inter',
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            SizedBox(width: 12),
                            Icon(
                              Icons.fingerprint,
                              size: 25,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  // LOGIN WITH MPIN
                  Positioned(
                    top: height * 0.785,
                    left: width * 0.055,
                    child: GestureDetector(
                      onTap: () {},
                      child: const Text(
                        'Or, login with mPIN',
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: Color(0xFF344054),
                        ),
                      ),
                    ),
                  ),

                  // FORGOT MPIN
                  Positioned(
                    top: height * 0.785,
                    right: width * 0.055,
                    child: GestureDetector(
                      onTap: () {},
                      child: const Text(
                        'Forgot mPIN?',
                        style: TextStyle(
                          fontFamily: 'Inter',
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: Color(0xFF344054),
                        ),
                      ),
                    ),
                  ),

                  // REACH US
                  Positioned(
                    bottom: height * 0.018,
                    left: width * 0.055,
                    child: GestureDetector(
                      onTap: () {},
                      child: Row(
                        children: const [
                          Icon(
                            Icons.chat_bubble_outline,
                            size: 17,
                            color: Color(0xFF697386),
                          ),
                          SizedBox(width: 8),
                          Text(
                            'Reach Us',
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontSize: 13,
                              fontWeight: FontWeight.w400,
                              color: Color(0xFF344054),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // MORE
                  Positioned(
                    bottom: height * 0.018,
                    right: width * 0.055,
                    child: GestureDetector(
                      onTap: () {},
                      child: Row(
                        children: const [
                          Icon(
                            Icons.apps,
                            size: 17,
                            color: Color(0xFF697386),
                          ),
                          SizedBox(width: 8),
                          Text(
                            'More',
                            style: TextStyle(
                              fontFamily: 'Inter',
                              fontSize: 13,
                              fontWeight: FontWeight.w400,
                              color: Color(0xFF344054),
                            ),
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
      ),
    );
  }
}


// ==============================================
// CUSTOM QR ICON
// ==============================================

class QRIconPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final double s = size.width;

    final paint = Paint()
      ..color = const Color(0xFF211A91)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 6
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final double corner = s * 0.5;

    // TOP LEFT
    canvas.drawLine(
      const Offset(2, 2),
      Offset(corner, 2),
      paint,
    );

    canvas.drawLine(
      const Offset(2, 2),
      Offset(2, corner),
      paint,
    );

    // TOP RIGHT
    canvas.drawLine(
      Offset(s - corner, 2),
      Offset(s - 2, 2),
      paint,
    );

    canvas.drawLine(
      Offset(s - 2, 2),
      Offset(s - 2, corner),
      paint,
    );

    // BOTTOM LEFT
    canvas.drawLine(
      Offset(2, s - corner),
      Offset(2, s - 2),
      paint,
    );

    canvas.drawLine(
      Offset(2, s - 2),
      Offset(corner, s - 2),
      paint,
    );

    // BOTTOM RIGHT
    canvas.drawLine(
      Offset(s - corner, s - 2),
      Offset(s - 2, s - 2),
      paint,
    );

    canvas.drawLine(
      Offset(s - 2, s - 2),
      Offset(s - 2, s - corner),
      paint,
    );

    // CENTER SCANNER
    final centerPaint = Paint()
      ..color = const Color(0xFF7664DB)
      ..style = PaintingStyle.fill;

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(
          center: Offset(s / 2, s / 2),
          width: s * 0.43,
          height: s * 0.60,
        ),
        const Radius.circular(3),
      ),
      centerPaint,
    );

    // HORIZONTAL LINE
    final linePaint = Paint()
      ..color = const Color(0xFF211A91)
      ..strokeWidth = 6;

    canvas.drawLine(
      Offset(2, s / 2),
      Offset(s - 2, s / 2),
      linePaint,
    );
  }

  @override
  bool shouldRepaint(covariant QRIconPainter oldDelegate) => false;
}


// ==============================================
// SWITCH CUSTOMER ID SCREEN
// ==============================================

class SwitchCustomerIdScreen extends StatefulWidget {
  final List<CustomerAccount> accounts;
  final int selectedIndex;

  const SwitchCustomerIdScreen({
    super.key,
    required this.accounts,
    required this.selectedIndex,
  });

  @override
  State<SwitchCustomerIdScreen> createState() =>
      _SwitchCustomerIdScreenState();
}

class _SwitchCustomerIdScreenState
    extends State<SwitchCustomerIdScreen> {
  late int selected;

  @override
  void initState() {
    super.initState();
    selected = widget.selectedIndex;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FF),
      appBar: AppBar(
        backgroundColor: const Color(0xFF080B62),
        foregroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Switch Customer ID',
          style: TextStyle(
            fontFamily: 'Inter',
            fontSize: 17,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {},
            child: const Text(
              '+ New',
              style: TextStyle(
                fontFamily: 'Inter',
                color: Colors.blue,
                fontSize: 13,
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.only(top: 10),
              itemCount: widget.accounts.length,
              itemBuilder: (context, index) {
                final account = widget.accounts[index];

                return InkWell(
                  onTap: () {
                    setState(() {
                      selected = index;
                    });
                  },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 12,
                    ),
                    child: Row(
                      children: [
                        Radio<int>(
                          value: index,
                          groupValue: selected,
                          activeColor: const Color(0xFF0754A5),
                          onChanged: (value) {
                            if (value != null) {
                              setState(() {
                                selected = value;
                              });
                            }
                          },
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (account.name.isNotEmpty) ...[
                                Text(
                                  account.name,
                                  style: const TextStyle(
                                    fontFamily: 'Inter',
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                    color: Color(0xFF344054),
                                  ),
                                ),
                                const SizedBox(height: 8),
                              ],
                              Text(
                                '*****${account.id}',
                                style: const TextStyle(
                                  fontFamily: 'Inter',
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400,
                                  color: Color(0xFF667085),
                                ),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          onPressed: () {},
                          icon: const Icon(
                            Icons.delete_outline,
                            color: Color(0xFFB6A0AD),
                            size: 19,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(22, 12, 22, 25),
            child: SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context, selected);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1746E8),
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(9),
                  ),
                ),
                child: const Text(
                  'Confirm',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}