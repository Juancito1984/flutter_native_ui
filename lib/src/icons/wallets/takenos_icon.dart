import 'package:flutter/widgets.dart';

import '../../utils/native_ui_helpers.dart';

/// Icono vectorial oficial de Takenos.
class TakenosIcon extends StatelessWidget {
  final double size;
  final String? semanticLabel;

  const TakenosIcon({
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
          painter: const _TakenosIconPainter(),
        ),
      ),
    );
  }
}

class _TakenosIconPainter extends CustomPainter {
  const _TakenosIconPainter();

  static final RRect _badgeRect = RRect.fromRectAndRadius(
    const Rect.fromLTWH(1.0, 1.0, 22.0, 22.0),
    const Radius.circular(4.8),
  );

  // Official Takenos hollow-loop + solid right dome mark (evenOdd).
  static final Path _markPath = Path()
    ..fillType = PathFillType.evenOdd
    // Outer silhouette
    ..moveTo(7.85, 15.42)
    ..lineTo(17.15, 15.42)
    ..cubicTo(18.38, 15.42, 18.72, 14.18, 18.54, 12.92)
    ..cubicTo(18.15, 10.22, 16.18, 8.5, 13.95, 8.5)
    ..cubicTo(13.25, 8.5, 12.6, 8.7, 12.06, 9.0)
    ..cubicTo(11.32, 8.78, 10.45, 8.75, 9.55, 8.95)
    ..cubicTo(7.15, 9.45, 5.52, 11.18, 5.58, 13.08)
    ..cubicTo(5.62, 14.45, 6.55, 15.42, 7.85, 15.42)
    ..close()
    // Inner hollow loop cutout on the left side
    ..moveTo(7.98, 14.42)
    ..cubicTo(7.08, 14.42, 6.48, 13.7, 6.48, 12.8)
    ..cubicTo(6.48, 11.22, 7.78, 9.8, 9.62, 9.48)
    ..cubicTo(10.22, 9.38, 10.85, 9.42, 11.38, 9.56)
    ..cubicTo(10.55, 10.35, 10.05, 11.55, 9.72, 12.8)
    ..cubicTo(9.45, 13.8, 8.82, 14.42, 7.98, 14.42)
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
          Color(0xFF7235EB),
          Color(0xFF6629DE),
        ],
      ).createShader(const Rect.fromLTWH(1.0, 1.0, 22.0, 22.0))
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final whitePaint = Paint()
      ..color = const Color(0xFFFFFFFF)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    canvas.drawRRect(_badgeRect, bgPaint);
    canvas.drawPath(_markPath, whitePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
