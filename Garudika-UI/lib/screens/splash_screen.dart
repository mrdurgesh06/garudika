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
      vsync: this, duration: const Duration(milliseconds: 1600),
    );
    _fadeAnim = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _controller,
          curve: const Interval(0.0, 0.6, curve: Curves.easeIn)),
    );
    _scaleAnim = Tween<double>(begin: 0.75, end: 1.0).animate(
      CurvedAnimation(parent: _controller,
          curve: const Interval(0.0, 0.65, curve: Curves.easeOutBack)),
    );
    _slideAnim = Tween<double>(begin: 24, end: 0).animate(
      CurvedAnimation(parent: _controller,
          curve: const Interval(0.4, 1.0, curve: Curves.easeOut)),
    );
    _controller.forward();
    Future.delayed(const Duration(milliseconds: 2800), () {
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
          builder: (context, _) => Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Logo image
              FadeTransition(
                opacity: _fadeAnim,
                child: ScaleTransition(
                  scale: _scaleAnim,
                  child: Image.asset(
                    'assets/images/logo/garudika.png',
                    width: 150,
                    height: 150,
                    fit: BoxFit.contain,
                    errorBuilder: (ctx, e, s) => SizedBox(
                      width: 150, height: 150,
                      child: CustomPaint(painter: _SplashLogoPainter()),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 28),
              // Brand name
              Transform.translate(
                offset: Offset(0, _slideAnim.value),
                child: FadeTransition(
                  opacity: _fadeAnim,
                  child: Column(
                    children: [
                      Text('GARUDIKA',
                        style: GoogleFonts.playfairDisplay(
                          fontSize: 36, fontWeight: FontWeight.w700,
                          color: AppColors.darkGreen, letterSpacing: 6,
                        )),
                      const SizedBox(height: 10),
                      // Gold divider
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(width: 48, height: 1,
                              color: AppColors.gold),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            child: Icon(Icons.diamond_outlined,
                                size: 10, color: AppColors.gold),
                          ),
                          Container(width: 48, height: 1,
                              color: AppColors.gold),
                        ],
                      ),
                      const SizedBox(height: 14),
                      Text('Wear Your Imagination',
                        style: GoogleFonts.poppins(
                          fontSize: 14, fontWeight: FontWeight.w400,
                          color: AppColors.textMedium, letterSpacing: 1.5,
                        )),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 80),
              FadeTransition(
                opacity: _fadeAnim,
                child: SizedBox(
                  width: 24, height: 24,
                  child: CircularProgressIndicator(
                    strokeWidth: 2, color: AppColors.gold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SplashLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2 - 5;
    final sagePaint = Paint()..color = AppColors.sageGreen;
    final goldPaint = Paint()..color = AppColors.lightGold;
    final blushPaint = Paint()..color = AppColors.blush;

    // Left upper wing
    canvas.drawPath(Path()
      ..moveTo(cx, cy)
      ..lineTo(cx - 60, cy - 30)
      ..lineTo(cx - 65, cy - 18)
      ..lineTo(cx - 10, cy + 12)
      ..close(), sagePaint);
    // Right upper wing
    canvas.drawPath(Path()
      ..moveTo(cx, cy)
      ..lineTo(cx + 60, cy - 30)
      ..lineTo(cx + 65, cy - 18)
      ..lineTo(cx + 10, cy + 12)
      ..close(), sagePaint);
    // Left gold streak
    canvas.drawPath(Path()
      ..moveTo(cx - 8, cy + 14)
      ..lineTo(cx - 54, cy - 2)
      ..lineTo(cx - 57, cy + 8)
      ..lineTo(cx - 4, cy + 24)
      ..close(), goldPaint);
    // Right gold streak
    canvas.drawPath(Path()
      ..moveTo(cx + 8, cy + 14)
      ..lineTo(cx + 54, cy - 2)
      ..lineTo(cx + 57, cy + 8)
      ..lineTo(cx + 4, cy + 24)
      ..close(), goldPaint);
    // Left blush
    canvas.drawPath(Path()
      ..moveTo(cx - 4, cy + 26)
      ..lineTo(cx - 40, cy + 14)
      ..lineTo(cx - 42, cy + 22)
      ..lineTo(cx - 2, cy + 34)
      ..close(), blushPaint);
    // Right blush
    canvas.drawPath(Path()
      ..moveTo(cx + 4, cy + 26)
      ..lineTo(cx + 40, cy + 14)
      ..lineTo(cx + 42, cy + 22)
      ..lineTo(cx + 2, cy + 34)
      ..close(), blushPaint);
    // Center V body
    canvas.drawPath(Path()
      ..moveTo(cx, cy - 16)
      ..lineTo(cx - 13, cy + 12)
      ..lineTo(cx, cy + 34)
      ..lineTo(cx + 13, cy + 12)
      ..close(), sagePaint);

    // Gold outline
    final ol = Paint()
      ..color = AppColors.gold.withOpacity(0.5)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0;
    canvas.drawPath(Path()
      ..moveTo(cx, cy)
      ..lineTo(cx - 60, cy - 30)
      ..lineTo(cx - 65, cy - 18)
      ..lineTo(cx - 10, cy + 12)
      ..close(), ol);
    canvas.drawPath(Path()
      ..moveTo(cx, cy)
      ..lineTo(cx + 60, cy - 30)
      ..lineTo(cx + 65, cy - 18)
      ..lineTo(cx + 10, cy + 12)
      ..close(), ol);
  }
  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}
