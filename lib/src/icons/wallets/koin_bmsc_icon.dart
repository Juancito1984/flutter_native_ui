import 'package:flutter/widgets.dart';

import '../../utils/native_ui_helpers.dart';

/// Icono vectorial oficial de Koin (Banco Mercantil Santa Cruz Bolivia).
class KoinBmscIcon extends StatelessWidget {
  final double size;
  final String? semanticLabel;

  const KoinBmscIcon({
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
          painter: const _KoinBmscIconPainter(),
        ),
      ),
    );
  }
}

class _KoinBmscIconPainter extends CustomPainter {
  const _KoinBmscIconPainter();

  static final RRect _badgeRect = RRect.fromRectAndRadius(
    const Rect.fromLTWH(1.0, 1.0, 22.0, 22.0),
    const Radius.circular(4.8),
  );

  // Left tapered rounded wedge of the Koin "K" monogram.
  static final Path _leftWedgePath = Path()
    ..moveTo(7.72, 12.22)
    ..lineTo(9.88, 12.22)
    ..quadraticBezierTo(10.32, 12.22, 10.12, 12.64)
    ..lineTo(8.18, 16.05)
    ..quadraticBezierTo(7.72, 16.72, 7.38, 15.98)
    ..lineTo(7.38, 12.62)
    ..quadraticBezierTo(7.38, 12.22, 7.72, 12.22)
    ..close();

  // Right bold angled chevron "<" of the Koin "K" monogram.
  static final Path _chevronPath = Path()
    ..moveTo(13.68, 7.12)
    ..lineTo(16.18, 7.12)
    ..quadraticBezierTo(16.65, 7.12, 16.4, 7.55)
    ..lineTo(13.92, 11.72)
    ..quadraticBezierTo(13.78, 11.96, 13.92, 12.22)
    ..lineTo(16.4, 16.45)
    ..quadraticBezierTo(16.65, 16.88, 16.18, 16.88)
    ..lineTo(13.68, 16.88)
    ..quadraticBezierTo(13.38, 16.88, 13.2, 16.58)
    ..lineTo(10.68, 12.35)
    ..quadraticBezierTo(10.48, 12.0, 10.68, 11.65)
    ..lineTo(13.2, 7.42)
    ..quadraticBezierTo(13.38, 7.12, 13.68, 7.12)
    ..close();

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final bgPaint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Color(0xFF063B20),
          Color(0xFF084E2B),
          Color(0xFF042A17),
        ],
        stops: [0.0, 0.48, 1.0],
      ).createShader(const Rect.fromLTWH(1.0, 1.0, 22.0, 22.0))
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final goldPaint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topRight,
        end: Alignment.bottomLeft,
        colors: [
          Color(0xFFFDF0CA),
          Color(0xFFE5CFA0),
          Color(0xFFB39360),
          Color(0xFF8C6E42),
        ],
        stops: [0.0, 0.32, 0.72, 1.0],
      ).createShader(const Rect.fromLTWH(7.2, 7.0, 9.6, 10.0))
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    canvas.drawRRect(_badgeRect, bgPaint);
    canvas.drawPath(_leftWedgePath, goldPaint);
    canvas.drawPath(_chevronPath, goldPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
