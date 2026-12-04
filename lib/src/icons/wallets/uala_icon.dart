import 'package:flutter/widgets.dart';

import '../../utils/native_ui_helpers.dart';

/// Icono vectorial oficial de Ualá (colores oficiales de marca).
class UalaIcon extends StatelessWidget {
  final double size;
  final String? semanticLabel;

  const UalaIcon({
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
          painter: const _UalaPainter(),
        ),
      ),
    );
  }
}

class _UalaPainter extends CustomPainter {
  const _UalaPainter();

  static final RRect _badgeRect = RRect.fromRectAndRadius(
    const Rect.fromLTWH(1.5, 1.5, 21.0, 21.0),
    const Radius.circular(5.0),
  );

  static final Path _uPath = Path()
    ..moveTo(7.3, 7.3)
    ..lineTo(7.3, 13.3)
    ..cubicTo(7.3, 16.0, 9.4, 17.6, 12.0, 17.6)
    ..cubicTo(14.6, 17.6, 16.7, 16.0, 16.7, 13.3)
    ..lineTo(16.7, 7.3);

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    canvas.drawRRect(
      _badgeRect,
      Paint()
        ..color = const Color(0xFF0052FF)
        ..isAntiAlias = true,
    );

    canvas.drawPath(
      _uPath,
      Paint()
        ..color = const Color(0xFFFFFFFF)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.4
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..isAntiAlias = true,
    );

    canvas.drawCircle(
      const Offset(16.8, 6.6),
      1.6,
      Paint()
        ..color = const Color(0xFFFF4B5C)
        ..isAntiAlias = true,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
