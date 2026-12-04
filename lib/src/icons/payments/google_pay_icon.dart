import 'package:flutter/widgets.dart';

import '../../utils/native_ui_helpers.dart';

/// Icono vectorial oficial de Google Pay (colores oficiales de marca).
class GooglePayIcon extends StatelessWidget {
  final double size;
  final String? semanticLabel;

  const GooglePayIcon({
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
          painter: const _GooglePayPainter(),
        ),
      ),
    );
  }
}

class _GooglePayPainter extends CustomPainter {
  const _GooglePayPainter();

  static final RRect _pillRect = RRect.fromRectAndRadius(
    const Rect.fromLTWH(0.8, 4.5, 22.4, 15.0),
    const Radius.circular(3.2),
  );

  // Segmentos de la "G" multicolor
  static final Path _payStroke = Path()
    ..moveTo(12.8, 15.6)
    ..lineTo(12.8, 9.4)
    ..lineTo(14.8, 9.4)
    ..cubicTo(16.0, 9.4, 16.6, 10.1, 16.6, 11.2)
    ..cubicTo(16.6, 12.3, 16.0, 13.0, 14.8, 13.0)
    ..lineTo(13.6, 13.0)
    ..moveTo(17.5, 12.6)
    ..cubicTo(17.8, 11.9, 19.1, 11.9, 19.2, 13.0)
    ..lineTo(19.2, 15.6)
    ..moveTo(19.2, 14.0)
    ..cubicTo(17.7, 14.0, 17.2, 14.5, 17.2, 15.0)
    ..cubicTo(17.2, 15.5, 17.9, 15.7, 18.7, 15.4)
    ..moveTo(20.2, 12.2)
    ..lineTo(21.1, 15.2)
    ..lineTo(22.0, 12.2)
    ..moveTo(21.1, 15.2)
    ..lineTo(20.5, 16.8);

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    canvas.drawRRect(
      _pillRect,
      Paint()
        ..color = const Color(0xFFFFFFFF)
        ..isAntiAlias = true,
    );
    canvas.drawRRect(
      _pillRect,
      Paint()
        ..color = const Color(0xFFDADCE0)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 0.8
        ..isAntiAlias = true,
    );

    const gCenter = Offset(7.2, 12.0);
    final gRect = Rect.fromCircle(center: gCenter, radius: 3.1);

    final arcPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.45
      ..strokeCap = StrokeCap.butt
      ..isAntiAlias = true;

    // Rojo superior
    arcPaint.color = const Color(0xFFEA4335);
    canvas.drawArc(gRect, -2.45, 1.75, false, arcPaint);

    // Amarillo izquierdo
    arcPaint.color = const Color(0xFFFBBC05);
    canvas.drawArc(gRect, 2.35, 1.5, false, arcPaint);

    // Verde inferior
    arcPaint.color = const Color(0xFF34A853);
    canvas.drawArc(gRect, 0.75, 1.65, false, arcPaint);

    // Azul derecho + barra horizontal de la G
    arcPaint.color = const Color(0xFF4285F4);
    canvas.drawArc(gRect, -0.1, 0.9, false, arcPaint);
    canvas.drawLine(
      const Offset(7.2, 12.0),
      const Offset(10.3, 12.0),
      arcPaint..strokeCap = StrokeCap.round,
    );

    final payPaint = Paint()
      ..color = const Color(0xFF5F6368)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.05
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;
    canvas.drawPath(_payStroke, payPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
