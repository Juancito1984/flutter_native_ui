import 'package:flutter/widgets.dart';

import '../../utils/native_ui_helpers.dart';

/// Icono vectorial oficial de Yape Perú (BCP, colores oficiales de marca).
class YapePeruIcon extends StatelessWidget {
  final double size;
  final String? semanticLabel;

  const YapePeruIcon({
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
          painter: const _YapePeruPainter(),
        ),
      ),
    );
  }
}

class _YapePeruPainter extends CustomPainter {
  const _YapePeruPainter();

  static final RRect _badgeRect = RRect.fromRectAndRadius(
    const Rect.fromLTWH(1.5, 1.5, 21.0, 21.0),
    const Radius.circular(5.0),
  );

  // Burbuja turquesa superior derecha
  static final Path _bubblePath = Path()
    ..moveTo(15.2, 4.2)
    ..cubicTo(18.0, 4.2, 20.0, 6.0, 20.0, 8.4)
    ..cubicTo(20.0, 10.8, 18.0, 12.6, 15.2, 12.6)
    ..cubicTo(14.5, 12.6, 13.8, 12.5, 13.2, 12.3)
    ..lineTo(11.6, 13.6)
    ..lineTo(12.0, 11.5)
    ..cubicTo(11.0, 10.7, 10.4, 9.6, 10.4, 8.4)
    ..cubicTo(10.4, 6.0, 12.4, 4.2, 15.2, 4.2)
    ..close();

  // Trazo estilizado "Y"
  static final Path _yPath = Path()
    ..moveTo(5.6, 9.4)
    ..lineTo(8.8, 14.0)
    ..lineTo(12.0, 9.4)
    ..moveTo(8.8, 14.0)
    ..lineTo(8.8, 19.2);

  // Trazo "S/" dentro de la burbuja
  static final Path _solesMark = Path()
    ..moveTo(14.7, 6.5)
    ..cubicTo(13.5, 6.2, 12.8, 6.9, 13.1, 7.6)
    ..cubicTo(13.4, 8.3, 15.1, 8.4, 15.1, 9.3)
    ..cubicTo(15.1, 10.1, 13.7, 10.4, 12.9, 9.9)
    ..moveTo(16.1, 10.4)
    ..lineTo(17.5, 6.4);

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    canvas.drawRRect(
      _badgeRect,
      Paint()
        ..color = const Color(0xFF742384)
        ..isAntiAlias = true,
    );

    canvas.drawPath(
      _bubblePath,
      Paint()
        ..color = const Color(0xFF0FC6B8)
        ..style = PaintingStyle.fill
        ..isAntiAlias = true,
    );

    canvas.drawPath(
      _yPath,
      Paint()
        ..color = const Color(0xFFFFFFFF)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.1
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..isAntiAlias = true,
    );

    canvas.drawPath(
      _solesMark,
      Paint()
        ..color = const Color(0xFFFFFFFF)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.15
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..isAntiAlias = true,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
