import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../app_colors.dart';

/// Splash ekranidagi Kreml uslubidagi illyustratsiya (230x250 SVG asosida).
class KremlinIllustration extends StatelessWidget {
  const KremlinIllustration({super.key});

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 230 / 250,
      child: CustomPaint(painter: _KremlinPainter()),
    );
  }
}

class _KremlinPainter extends CustomPainter {
  static const double _viewWidth = 230;
  static const double _viewHeight = 250;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.scale(size.width / _viewWidth, size.height / _viewHeight);

    // Devor
    canvas.drawRect(
      const Rect.fromLTWH(20, 170, 190, 70),
      Paint()..color = kKremlinWall,
    );
    canvas.drawRect(
      const Rect.fromLTWH(20, 206, 190, 6),
      Paint()..color = kKremlinCream,
    );

    // Devor ustidagi minoralar (kanguralar)
    final merlonPaint = Paint()
      ..color = kKremlinCream
      ..style = PaintingStyle.stroke
      ..strokeWidth = 5;
    for (final x in [30.0, 62.0, 154.0, 186.0]) {
      final path = Path()
        ..moveTo(x, 240)
        ..lineTo(x, 190)
        ..lineTo(x + 14, 190)
        ..lineTo(x + 14, 240);
      canvas.drawPath(path, merlonPaint);
    }

    // Markaziy minora
    canvas.drawRect(
      const Rect.fromLTWH(98, 60, 34, 112),
      Paint()..color = kKremlinTower,
    );
    final bandPaint = Paint()
      ..color = kKremlinCream
      ..strokeWidth = 4;
    for (final y in [100.0, 120.0, 140.0]) {
      canvas.drawLine(Offset(98, y), Offset(132, y), bandPaint);
    }

    // Shpil
    final spire = Path()
      ..moveTo(115, 0)
      ..lineTo(125, 62)
      ..lineTo(105, 62)
      ..close();
    canvas.drawPath(spire, Paint()..color = kKremlinSpire);

    // Gumbazlar
    _dome(canvas, 30, 125, 46, 62, kDomeGold);
    _dome(canvas, 154, 125, 46, 62, kDomeGreen);
    _dome(canvas, 62, 105, 42, 62, kDomeRed);
    _dome(canvas, 126, 105, 42, 62, kDomeBlue);
    _dome(canvas, 92, 30, 46, 66, kDomeYellow);

    canvas.restore();
  }

  /// SVG `<symbol viewBox="0 0 30 44">` ning `preserveAspectRatio="xMidYMid meet"`
  /// ko'rinishini takrorlaydi.
  void _dome(
    Canvas canvas,
    double x,
    double y,
    double w,
    double h,
    Color color,
  ) {
    const double vw = 30;
    const double vh = 44;
    final s = math.min(w / vw, h / vh);
    final dx = x + (w - vw * s) / 2;
    final dy = y + (h - vh * s) / 2;

    final path = Path()
      ..moveTo(15, 1)
      ..cubicTo(17, 10, 28, 14, 28, 25)
      ..cubicTo(28, 32, 22, 35, 15, 35)
      ..cubicTo(8, 35, 2, 32, 2, 25)
      ..cubicTo(2, 14, 13, 10, 15, 1)
      ..close();

    canvas.save();
    canvas.translate(dx, dy);
    canvas.scale(s);
    canvas.drawPath(path, Paint()..color = color);
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
