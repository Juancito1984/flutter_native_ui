import 'package:flutter/widgets.dart';

import '../../utils/native_ui_helpers.dart';

/// Icono vectorial oficial de PSE Colombia (colores oficiales de marca).
class PseIcon extends StatelessWidget {
  final double size;
  final String? semanticLabel;

  const PseIcon({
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
          painter: const _PsePainter(),
        ),
      ),
    );
  }
}

class _PsePainter extends CustomPainter {
  const _PsePainter();

  static final Path _pseGlyph = Path()
    // P
    ..moveTo(5.6, 15.2)
    ..lineTo(5.6, 9.0)
    ..lineTo(8.0, 9.0)
    ..cubicTo(9.3, 9.0, 9.9, 9.7, 9.9, 10.8)
    ..cubicTo(9.9, 11.9, 9.3, 12.6, 8.0, 12.6)
    ..lineTo(5.6, 12.6)
    // S
    ..moveTo(13.8, 9.4)
    ..cubicTo(12.2, 8.6, 10.9, 9.5, 11.1, 10.7)
    ..cubicTo(11.3, 12.0, 14.1, 12.1, 14.1, 13.7)
    ..cubicTo(14.1, 15.1, 12.2, 15.6, 10.8, 14.8)
    // E
    ..moveTo(18.6, 9.0)
    ..lineTo(15.8, 9.0)
    ..lineTo(15.8, 15.0)
    ..lineTo(18.6, 15.0)
    ..moveTo(15.8, 12.0)
    ..lineTo(18.1, 12.0);

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    canvas.drawCircle(
      const Offset(12.0, 12.0),
      10.5,
      Paint()
        ..color = const Color(0xFF0033A0)
        ..isAntiAlias = true,
    );

    canvas.drawArc(
      const Rect.fromLTWH(2.6, 2.6, 18.8, 18.8),
      -0.75,
      1.8,
      false,
      Paint()
        ..color = const Color(0xFFFFD100)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.0
        ..strokeCap = StrokeCap.round
        ..isAntiAlias = true,
    );

    canvas.drawPath(
      _pseGlyph,
      Paint()
        ..color = const Color(0xFFFFFFFF)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.35
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..isAntiAlias = true,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
