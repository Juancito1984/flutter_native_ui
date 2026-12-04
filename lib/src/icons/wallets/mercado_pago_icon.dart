import 'package:flutter/widgets.dart';

import '../../utils/native_ui_helpers.dart';

/// Icono vectorial oficial de Mercado Pago (colores oficiales de marca).
class MercadoPagoIcon extends StatelessWidget {
  final double size;
  final String? semanticLabel;

  const MercadoPagoIcon({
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
          painter: const _MercadoPagoPainter(),
        ),
      ),
    );
  }
}

class _MercadoPagoPainter extends CustomPainter {
  const _MercadoPagoPainter();

  static final RRect _badgeRect = RRect.fromRectAndRadius(
    const Rect.fromLTWH(1.5, 1.5, 21.0, 21.0),
    const Radius.circular(5.0),
  );

  static const Rect _ovalRect = Rect.fromLTWH(4.2, 6.8, 15.6, 10.4);

  // Apretón de manos estilizado dentro del óvalo
  static final Path _handshake = Path()
    ..moveTo(6.3, 11.4)
    ..cubicTo(8.2, 10.0, 10.1, 10.2, 12.0, 11.7)
    ..cubicTo(13.9, 10.2, 15.8, 10.0, 17.7, 11.4)
    ..moveTo(8.0, 13.3)
    ..cubicTo(9.8, 14.4, 14.2, 14.4, 16.0, 13.3)
    ..moveTo(10.5, 11.7)
    ..lineTo(12.0, 13.0)
    ..lineTo(13.5, 11.7);

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    canvas.drawRRect(
      _badgeRect,
      Paint()
        ..color = const Color(0xFF00B1EA)
        ..isAntiAlias = true,
    );

    canvas.drawOval(
      _ovalRect,
      Paint()
        ..color = const Color(0xFFFFFFFF)
        ..style = PaintingStyle.fill
        ..isAntiAlias = true,
    );

    canvas.drawPath(
      _handshake,
      Paint()
        ..color = const Color(0xFF003087)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.45
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..isAntiAlias = true,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
