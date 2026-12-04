import 'package:flutter/widgets.dart';

import '../../utils/native_ui_helpers.dart';

/// Icono vectorial oficial de Nubank (colores oficiales de marca).
class NubankIcon extends StatelessWidget {
  final double size;
  final String? semanticLabel;

  const NubankIcon({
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
          painter: const _NubankPainter(),
        ),
      ),
    );
  }
}

class _NubankPainter extends CustomPainter {
  const _NubankPainter();

  static final RRect _badgeRect = RRect.fromRectAndRadius(
    const Rect.fromLTWH(1.5, 1.5, 21.0, 21.0),
    const Radius.circular(5.0),
  );

  // Cintas estilizadas "nu"
  static final Path _nuMark = Path()
    ..moveTo(5.6, 15.6)
    ..lineTo(5.6, 10.6)
    ..cubicTo(5.6, 8.7, 7.1, 7.9, 8.7, 7.9)
    ..cubicTo(10.3, 7.9, 11.5, 8.9, 11.5, 10.7)
    ..lineTo(11.5, 15.6)
    ..moveTo(12.5, 8.2)
    ..lineTo(12.5, 13.3)
    ..cubicTo(12.5, 15.1, 13.7, 16.1, 15.3, 16.1)
    ..cubicTo(16.9, 16.1, 18.4, 15.1, 18.4, 13.3)
    ..lineTo(18.4, 8.2);

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    canvas.drawRRect(
      _badgeRect,
      Paint()
        ..color = const Color(0xFF820AD1)
        ..isAntiAlias = true,
    );

    canvas.drawPath(
      _nuMark,
      Paint()
        ..color = const Color(0xFFFFFFFF)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.05
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..isAntiAlias = true,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
