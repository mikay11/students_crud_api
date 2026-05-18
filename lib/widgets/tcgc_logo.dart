import 'dart:math' as math;
import 'package:flutter/material.dart';

class TCGCIcon extends StatelessWidget {
  final double size;
  const TCGCIcon({super.key, this.size = 48});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(size, size),
      painter: _TCGCLogoPainter(),
    );
  }
}

class _TCGCLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;

    final outerPaint = Paint()
      ..color = const Color(0xFF1B5E20)
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.04;

    canvas.drawCircle(center, radius * 0.95, outerPaint);

    final innerPaint = Paint()
      ..color = const Color(0xFFFFB300)
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.02;

    canvas.drawCircle(center, radius * 0.88, innerPaint);

    final bookPaint = Paint()
      ..color = const Color(0xFF1B5E20)
      ..style = PaintingStyle.fill;

    final bookPath = Path();
    final bookCenter = Offset(center.dx, center.dy - size.height * 0.05);
    final bookWidth = size.width * 0.35;
    final bookHeight = size.height * 0.25;

    bookPath.moveTo(bookCenter.dx - bookWidth / 2, bookCenter.dy);
    bookPath.lineTo(bookCenter.dx - bookWidth / 2, bookCenter.dy - bookHeight);
    bookPath.lineTo(bookCenter.dx, bookCenter.dy - bookHeight * 1.1);
    bookPath.lineTo(bookCenter.dx + bookWidth / 2, bookCenter.dy - bookHeight);
    bookPath.lineTo(bookCenter.dx + bookWidth / 2, bookCenter.dy);
    bookPath.lineTo(bookCenter.dx, bookCenter.dy - bookHeight * 0.15);
    bookPath.close();
    canvas.drawPath(bookPath, bookPaint);

    final goldAccent = Paint()
      ..color = const Color(0xFFFFB300)
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.015;
    canvas.drawPath(bookPath, goldAccent);

    final starPaint = Paint()
      ..color = const Color(0xFFFFB300)
      ..style = PaintingStyle.fill;

    final starCenter = Offset(center.dx, center.dy + size.height * 0.2);
    _drawStar(canvas, starCenter, size.width * 0.12, starPaint);

    final textPainter = TextPainter(
      text: const TextSpan(
        text: 'TCGC',
        style: TextStyle(
          color: Color(0xFF1B5E20),
          fontSize: 10,
          fontWeight: FontWeight.bold,
          fontFamily: 'serif',
        ),
      ),
      textDirection: TextDirection.ltr,
    );
    textPainter.layout();
    textPainter.paint(
      canvas,
      Offset(center.dx - textPainter.width / 2, center.dy + size.height * 0.32),
    );
  }

  void _drawStar(Canvas canvas, Offset center, double radius, Paint paint) {
    final path = Path();
    const points = 5;
    const innerRadiusRatio = 0.4;

    for (int i = 0; i < points * 2; i++) {
      final r = i.isEven ? radius : radius * innerRadiusRatio;
      final angle = (i * math.pi / points) - math.pi / 2;
      final x = center.dx + r * math.cos(angle);
      final y = center.dy + r * math.sin(angle);

      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }
    path.close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class TCGCLogo extends StatelessWidget {
  final double height;
  final bool showText;

  const TCGCLogo({
    super.key,
    this.height = 80,
    this.showText = true,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.1),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: TCGCIcon(size: height * 0.7),
        ),
        if (showText) ...[
          const SizedBox(width: 12),
          Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'TANGUB CITY',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF1B5E20),
                  letterSpacing: 1.5,
                ),
              ),
              Text(
                'GLOBAL COLLEGE',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w900,
                  color: const Color(0xFFFFB300),
                  letterSpacing: 0.5,
                  shadows: const [
                    Shadow(
                      color: Colors.black26,
                      offset: Offset(1, 1),
                      blurRadius: 2,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }
}