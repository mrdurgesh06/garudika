import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';

class GarudikaLogo extends StatelessWidget {
  final String size; // 'small', 'medium', 'large'

  const GarudikaLogo({super.key, this.size = 'medium'});

  @override
  Widget build(BuildContext context) {
    final double fontSize = size == 'small' ? 18 : size == 'large' ? 32 : 24;
    final double logoHeight = size == 'small' ? 28 : size == 'large' ? 52 : 38;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset(
          'assets/images/logo/garudika.png',
          height: logoHeight,
          fit: BoxFit.contain,
          errorBuilder: (ctx, err, stack) => SizedBox(
            width: logoHeight,
            height: logoHeight,
            child: CustomPaint(painter: _MiniGarudaPainter()),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          'GARUDIKA',
          style: GoogleFonts.playfairDisplay(
            fontSize: fontSize,
            fontWeight: FontWeight.w700,
            color: AppColors.darkGreen,
            letterSpacing: 2,
          ),
        ),
      ],
    );
  }
}

class _MiniGarudaPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;
    final sagePaint = Paint()..color = AppColors.sageGreen;
    final goldPaint = Paint()..color = AppColors.lightGold;

    final leftWing = Path()
      ..moveTo(cx, cy)
      ..lineTo(cx - size.width * 0.45, cy - size.height * 0.25)
      ..lineTo(cx - size.width * 0.5, cy - size.height * 0.1)
      ..lineTo(cx - size.width * 0.05, cy + size.height * 0.1)
      ..close();
    canvas.drawPath(leftWing, sagePaint);

    final rightWing = Path()
      ..moveTo(cx, cy)
      ..lineTo(cx + size.width * 0.45, cy - size.height * 0.25)
      ..lineTo(cx + size.width * 0.5, cy - size.height * 0.1)
      ..lineTo(cx + size.width * 0.05, cy + size.height * 0.1)
      ..close();
    canvas.drawPath(rightWing, sagePaint);

    final outline = Paint()
      ..color = AppColors.gold
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.8;
    canvas.drawPath(leftWing, outline);
    canvas.drawPath(rightWing, outline);

    final body = Path()
      ..moveTo(cx, cy - size.height * 0.15)
      ..lineTo(cx - size.width * 0.1, cy + size.height * 0.1)
      ..lineTo(cx, cy + size.height * 0.25)
      ..lineTo(cx + size.width * 0.1, cy + size.height * 0.1)
      ..close();
    canvas.drawPath(body, goldPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}
