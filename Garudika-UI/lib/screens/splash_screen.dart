import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnim;
  late Animation<double> _scaleAnim;
  late Animation<double> _slideAnim;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this, duration: const Duration(milliseconds: 1800),
    );
    _fadeAnim = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _controller, curve: const Interval(0.0, 0.6, curve: Curves.easeIn)),
    );
    _scaleAnim = Tween<double>(begin: 0.7, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: const Interval(0.0, 0.6, curve: Curves.easeOutBack)),
    );
    _slideAnim = Tween<double>(begin: 30, end: 0).animate(
      CurvedAnimation(parent: _controller, curve: const Interval(0.4, 1.0, curve: Curves.easeOut)),
    );
    _controller.forward();
    Future.delayed(const Duration(milliseconds: 3000), () {
      if (mounted) Navigator.pushReplacementNamed(context, '/home');
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,
      body: Center(
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Logo placeholder (G with wings icon)
                FadeTransition(
                  opacity: _fadeAnim,
                  child: ScaleTransition(
                    scale: _scaleAnim,
                    child: _buildLogoIcon(),
                  ),
                ),
                const SizedBox(height: 24),
                // Brand name
                Transform.translate(
                  offset: Offset(0, _slideAnim.value),
                  child: FadeTransition(
                    opacity: _fadeAnim,
                    child: Column(
                      children: [
                        Text(
                          'GARUDIKA',
                          style: GoogleFonts.playfairDisplay(
                            fontSize: 34,
                            fontWeight: FontWeight.w700,
                            color: AppColors.darkGreen,
                            letterSpacing: 5,
                          ),
                        ),
                        const SizedBox(height: 8),
                        // Gold divider
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(width: 40, height: 1, color: AppColors.gold),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 8),
                              child: Icon(Icons.diamond_outlined, size: 10, color: AppColors.gold),
                            ),
                            Container(width: 40, height: 1, color: AppColors.gold),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'Wear Your Imagination',
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                            color: AppColors.textMedium,
                            letterSpacing: 1.2,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 80),
                // Loading indicator
                FadeTransition(
                  opacity: _fadeAnim,
                  child: SizedBox(
                    width: 28,
                    height: 28,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: AppColors.gold,
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildLogoIcon() {
    // Garuda wings SVG-style icon using CustomPaint
    return SizedBox(
      width: 140,
      height: 140,
      child: CustomPaint(
        painter: _GarudaLogoPainter(),
      ),
    );
  }
}

class _GarudaLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final sagePaint = Paint()..color = AppColors.sageGreen;
    final goldPaint = Paint()..color = AppColors.lightGold;
    final blushPaint = Paint()..color = AppColors.blush;

    final cx = size.width / 2;
    final cy = size.height / 2 - 5;

    // Left wing - upper (sage green)
    final leftWingUpper = Path()
      ..moveTo(cx, cy)
      ..lineTo(cx - 60, cy - 30)
      ..lineTo(cx - 65, cy - 20)
      ..lineTo(cx - 10, cy + 10)
      ..close();
    canvas.drawPath(leftWingUpper, sagePaint);

    // Right wing - upper (sage green)
    final rightWingUpper = Path()
      ..moveTo(cx, cy)
      ..lineTo(cx + 60, cy - 30)
      ..lineTo(cx + 65, cy - 20)
      ..lineTo(cx + 10, cy + 10)
      ..close();
    canvas.drawPath(rightWingUpper, sagePaint);

    // Left wing - middle (gold)
    final leftWingMid = Path()
      ..moveTo(cx - 10, cy + 12)
      ..lineTo(cx - 55, cy - 5)
      ..lineTo(cx - 58, cy + 5)
      ..lineTo(cx - 5, cy + 22)
      ..close();
    canvas.drawPath(leftWingMid, goldPaint);

    // Right wing - middle (gold)
    final rightWingMid = Path()
      ..moveTo(cx + 10, cy + 12)
      ..lineTo(cx + 55, cy - 5)
      ..lineTo(cx + 58, cy + 5)
      ..lineTo(cx + 5, cy + 22)
      ..close();
    canvas.drawPath(rightWingMid, goldPaint);

    // Left wing - lower (blush)
    final leftWingLow = Path()
      ..moveTo(cx - 5, cy + 24)
      ..lineTo(cx - 42, cy + 12)
      ..lineTo(cx - 44, cy + 20)
      ..lineTo(cx - 2, cy + 32)
      ..close();
    canvas.drawPath(leftWingLow, blushPaint);

    // Right wing - lower (blush)
    final rightWingLow = Path()
      ..moveTo(cx + 5, cy + 24)
      ..lineTo(cx + 42, cy + 12)
      ..lineTo(cx + 44, cy + 20)
      ..lineTo(cx + 2, cy + 32)
      ..close();
    canvas.drawPath(rightWingLow, blushPaint);

    // Center body / V shape (sage green)
    final body = Path()
      ..moveTo(cx, cy - 15)
      ..lineTo(cx - 12, cy + 10)
      ..lineTo(cx, cy + 30)
      ..lineTo(cx + 12, cy + 10)
      ..close();
    canvas.drawPath(body, sagePaint);

    // Gold outline on wings
    final outlinePaint = Paint()
      ..color = AppColors.gold.withOpacity(0.6)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;
    canvas.drawPath(leftWingUpper, outlinePaint);
    canvas.drawPath(rightWingUpper, outlinePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
