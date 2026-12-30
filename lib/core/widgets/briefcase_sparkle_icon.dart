import 'package:flutter/material.dart';

/// Custom-painted rounded briefcase outline with a center 4-point sparkle star,
/// matching the exact Job Hunter brand mark in the Figma designs.
class BriefcaseSparkleIcon extends StatelessWidget {
  const BriefcaseSparkleIcon({
    super.key,
    this.size = 28,
    this.color = Colors.white,
    this.strokeWidth = 2.0,
  });

  final double size;
  final Color color;
  final double strokeWidth;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _BriefcaseSparklePainter(
          color: color,
          strokeWidth: strokeWidth,
        ),
      ),
    );
  }
}

class _BriefcaseSparklePainter extends CustomPainter {
  _BriefcaseSparklePainter({
    required this.color,
    required this.strokeWidth,
  });

  final Color color;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    // Outer rounded body
    final bodyRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(w * 0.1, h * 0.27, w * 0.8, h * 0.56),
      Radius.circular(w * 0.16),
    );
    canvas.drawRRect(bodyRect, paint);

    // Top handle arch
    final handle = Path()
      ..moveTo(w * 0.34, h * 0.27)
      ..lineTo(w * 0.34, h * 0.20)
      ..quadraticBezierTo(w * 0.34, h * 0.12, w * 0.42, h * 0.12)
      ..lineTo(w * 0.58, h * 0.12)
      ..quadraticBezierTo(w * 0.66, h * 0.12, w * 0.66, h * 0.20)
      ..lineTo(w * 0.66, h * 0.27);
    canvas.drawPath(handle, paint);

    // Curved front flap seam
    final flap = Path()
      ..moveTo(w * 0.1, h * 0.47)
      ..quadraticBezierTo(w * 0.5, h * 0.57, w * 0.9, h * 0.47);
    canvas.drawPath(flap, paint);

    // Center 4-point sparkle star
    final cx = w * 0.5;
    final cy = h * 0.52;
    final rOuter = w * 0.11;
    final rInner = w * 0.036;
    final star = Path()
      ..moveTo(cx, cy - rOuter)
      ..quadraticBezierTo(cx + rInner, cy - rInner, cx + rOuter, cy)
      ..quadraticBezierTo(cx + rInner, cy + rInner, cx, cy + rOuter)
      ..quadraticBezierTo(cx - rInner, cy + rInner, cx - rOuter, cy)
      ..quadraticBezierTo(cx - rInner, cy - rInner, cx, cy - rOuter)
      ..close();

    final starPaint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;
    canvas.drawPath(star, starPaint);
  }

  @override
  bool shouldRepaint(covariant _BriefcaseSparklePainter oldDelegate) =>
      oldDelegate.color != color || oldDelegate.strokeWidth != strokeWidth;
}
