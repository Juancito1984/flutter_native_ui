import 'package:flutter/widgets.dart';

import '../../utils/native_ui_helpers.dart';

/// Icono vectorial oficial de altoke (BancoSol Bolivia).
class AltokeIcon extends StatelessWidget {
  final double size;
  final String? semanticLabel;

  const AltokeIcon({
    super.key,
    this.size = 24.0,
    this.semanticLabel,
  });

  @override
  Widget build(BuildContext context) {
    return wrapWithSemantics(
      semanticLabel: semanticLabel,
      child: SizedBox(
        width: size,
        height: size,
        child: CustomPaint(
          size: Size(size, size),
          painter: const _AltokeIconPainter(),
        ),
      ),
    );
  }
}

class _AltokeIconPainter extends CustomPainter {
  const _AltokeIconPainter();

  static final RRect _badgeRect = RRect.fromRectAndRadius(
    const Rect.fromLTWH(1.0, 1.0, 22.0, 22.0),
    const Radius.circular(4.8),
  );

  // Geometric bold lowercase "t" monogram.
  static final Path _tPath = Path()
    ..moveTo(6.72, 4.95)
    ..quadraticBezierTo(7.72, 4.68, 8.72, 4.95)
    ..lineTo(8.72, 7.65)
    ..lineTo(10.85, 7.65)
    ..quadraticBezierTo(11.12, 8.52, 10.85, 9.4)
    ..lineTo(8.72, 9.4)
    ..lineTo(8.72, 11.65)
    ..cubicTo(8.72, 12.55, 9.22, 12.92, 9.96, 12.75)
    ..quadraticBezierTo(10.3, 12.66, 10.62, 12.42)
    ..quadraticBezierTo(11.0, 13.02, 11.3, 13.7)
    ..cubicTo(10.65, 14.28, 9.8, 14.65, 8.88, 14.65)
    ..cubicTo(7.38, 14.65, 6.72, 13.68, 6.72, 11.98)
    ..close();

  // Geometric bold lowercase "k" monogram.
  static final Path _kPath = Path()
    ..moveTo(11.75, 4.95)
    ..quadraticBezierTo(12.74, 4.68, 13.72, 4.95)
    ..lineTo(13.72, 10.18)
    ..cubicTo(14.55, 9.58, 15.25, 8.64, 15.75, 7.58)
    ..lineTo(18.12, 7.58)
    ..cubicTo(17.48, 9.02, 16.65, 10.1, 15.7, 10.98)
    ..lineTo(18.42, 14.4)
    ..lineTo(15.95, 14.4)
    ..lineTo(14.12, 11.98)
    ..quadraticBezierTo(13.9, 12.2, 13.72, 12.36)
    ..lineTo(13.72, 14.4)
    ..quadraticBezierTo(12.74, 14.62, 11.75, 14.4)
    ..close();

  // Signature turquoise smile curve beneath "tk".
  static final Path _smilePath = Path()
    ..moveTo(8.62, 17.55)
    ..cubicTo(10.75, 18.88, 14.05, 18.88, 16.18, 17.55);

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final bgPaint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Color(0xFFF6AE00),
          Color(0xFFF07B00),
          Color(0xFFE55B00),
        ],
        stops: [0.0, 0.55, 1.0],
      ).createShader(const Rect.fromLTWH(1.0, 1.0, 22.0, 22.0))
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final whitePaint = Paint()
      ..color = const Color(0xFFFFFFFF)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final smilePaint = Paint()
      ..color = const Color(0xFF4CBAD9)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.05
      ..strokeCap = StrokeCap.round
      ..isAntiAlias = true;

    canvas.drawRRect(_badgeRect, bgPaint);
    canvas.drawPath(_tPath, whitePaint);
    canvas.drawPath(_kPath, whitePaint);
    canvas.drawPath(_smilePath, smilePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
