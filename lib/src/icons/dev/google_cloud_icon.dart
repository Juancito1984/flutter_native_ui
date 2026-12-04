import 'package:flutter/widgets.dart';

import '../../utils/native_ui_helpers.dart';

/// Icono vectorial oficial de Google Cloud Platform (colores oficiales de marca).
class GoogleCloudIcon extends StatelessWidget {
  final double size;
  final String? semanticLabel;

  const GoogleCloudIcon({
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
          painter: const _GoogleCloudPainter(),
        ),
      ),
    );
  }
}

class _GoogleCloudPainter extends CustomPainter {
  const _GoogleCloudPainter();

  // Segmento superior rojo
  static final Path _redWing = Path()
    ..moveTo(15.4, 8.6)
    ..cubicTo(14.5, 6.7, 12.6, 5.5, 10.4, 5.5)
    ..cubicTo(7.4, 5.5, 5.0, 7.9, 5.0, 10.9)
    ..lineTo(8.2, 10.9)
    ..cubicTo(8.2, 9.6, 9.2, 8.6, 10.5, 8.6)
    ..cubicTo(11.6, 8.6, 12.5, 9.3, 12.8, 10.3)
    ..close();

  // Segmento izquierdo amarillo
  static final Path _yellowWing = Path()
    ..moveTo(5.0, 10.9)
    ..cubicTo(3.1, 11.4, 1.8, 13.0, 1.8, 15.0)
    ..cubicTo(1.8, 17.4, 3.8, 19.3, 6.3, 19.3)
    ..lineTo(8.2, 19.3)
    ..lineTo(8.2, 16.2)
    ..lineTo(6.3, 16.2)
    ..cubicTo(5.4, 16.2, 4.9, 15.6, 4.9, 14.9)
    ..cubicTo(4.9, 14.2, 5.5, 13.6, 6.3, 13.6)
    ..lineTo(8.2, 13.6)
    ..lineTo(8.2, 10.9)
    ..close();

  // Base verde
  static final Path _greenBase = Path()
    ..moveTo(8.2, 16.2)
    ..lineTo(17.5, 16.2)
    ..lineTo(17.5, 19.3)
    ..lineTo(8.2, 19.3)
    ..close();

  // Ala derecha azul
  static final Path _blueWing = Path()
    ..moveTo(15.4, 8.6)
    ..lineTo(12.8, 10.3)
    ..cubicTo(13.2, 10.9, 13.8, 11.3, 14.7, 11.3)
    ..lineTo(17.5, 11.3)
    ..cubicTo(18.5, 11.3, 19.2, 12.4, 19.2, 13.8)
    ..cubicTo(19.2, 15.1, 18.4, 16.2, 17.5, 16.2)
    ..lineTo(17.5, 19.3)
    ..cubicTo(20.2, 19.3, 22.3, 16.9, 22.3, 13.8)
    ..cubicTo(22.3, 10.7, 20.0, 8.3, 17.0, 8.3)
    ..cubicTo(16.4, 8.3, 15.9, 8.4, 15.4, 8.6)
    ..close();

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    canvas.drawPath(
      _redWing,
      Paint()
        ..color = const Color(0xFFEA4335)
        ..isAntiAlias = true,
    );
    canvas.drawPath(
      _yellowWing,
      Paint()
        ..color = const Color(0xFFFBBC05)
        ..isAntiAlias = true,
    );
    canvas.drawPath(
      _greenBase,
      Paint()
        ..color = const Color(0xFF34A853)
        ..isAntiAlias = true,
    );
    canvas.drawPath(
      _blueWing,
      Paint()
        ..color = const Color(0xFF4285F4)
        ..isAntiAlias = true,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
