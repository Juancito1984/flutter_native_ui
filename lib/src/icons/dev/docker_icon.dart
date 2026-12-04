import 'package:flutter/widgets.dart';

import '../../utils/native_ui_helpers.dart';

/// Icono vectorial oficial de Docker (ballena con contenedores `#2496ED` o color personalizado).
class DockerIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final String? semanticLabel;

  const DockerIcon({
    super.key,
    this.size = 24.0,
    this.color,
    this.semanticLabel,
  });

  @override
  Widget build(BuildContext context) {
    final activeColor = color ?? const Color(0xFF2496ED);

    return wrapWithSemantics(
      semanticLabel: semanticLabel,
      child: SizedBox(
        width: size,
        height: size,
        child: CustomPaint(
          size: Size(size, size),
          painter: _DockerPainter(color: activeColor),
        ),
      ),
    );
  }
}

class _DockerPainter extends CustomPainter {
  final Color color;

  const _DockerPainter({required this.color});

  static final Path _whaleBody = Path()
    ..moveTo(2.4, 12.6)
    ..lineTo(17.7, 12.6)
    ..cubicTo(18.7, 11.4, 19.6, 10.6, 20.6, 10.2)
    ..cubicTo(20.9, 11.1, 21.1, 11.9, 21.0, 12.7)
    ..cubicTo(21.7, 12.6, 22.3, 12.8, 22.7, 13.3)
    ..cubicTo(22.1, 14.3, 21.1, 14.7, 19.9, 14.6)
    ..cubicTo(18.5, 17.7, 15.1, 19.7, 10.6, 19.7)
    ..cubicTo(5.6, 19.7, 2.4, 16.8, 2.4, 12.6)
    ..close();

  static const List<Rect> _containers = [
    Rect.fromLTWH(5.0, 9.4, 2.2, 2.2),
    Rect.fromLTWH(7.8, 9.4, 2.2, 2.2),
    Rect.fromLTWH(10.6, 9.4, 2.2, 2.2),
    Rect.fromLTWH(13.4, 9.4, 2.2, 2.2),
    Rect.fromLTWH(7.8, 6.6, 2.2, 2.2),
    Rect.fromLTWH(10.6, 6.6, 2.2, 2.2),
    Rect.fromLTWH(10.6, 3.8, 2.2, 2.2),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final fillPaint = Paint()
      ..color = color
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    canvas.drawPath(_whaleBody, fillPaint);

    for (final box in _containers) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(box, const Radius.circular(0.35)),
        fillPaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _DockerPainter oldDelegate) =>
      oldDelegate.color != color;
}
