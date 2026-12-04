import 'package:flutter/widgets.dart';

import '../../utils/native_ui_helpers.dart';

/// Icono vectorial oficial de Plin Perú (colores oficiales de marca).
class PlinIcon extends StatelessWidget {
  final double size;
  final String? semanticLabel;

  const PlinIcon({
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
          painter: const _PlinPainter(),
        ),
      ),
    );
  }
}

class _PlinPainter extends CustomPainter {
  const _PlinPainter();

  static final Path _pMark = Path()
    ..moveTo(9.0, 17.5)
    ..lineTo(9.0, 6.8)
    ..lineTo(13.2, 6.8)
    ..cubicTo(15.9, 6.8, 17.4, 8.2, 17.4, 10.4)
    ..cubicTo(17.4, 12.6, 15.9, 14.0, 13.2, 14.0)
    ..lineTo(9.0, 14.0);

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    const badgeRect = Rect.fromLTWH(1.5, 1.5, 21.0, 21.0);
    final shader = const LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [Color(0xFF00D1B2), Color(0xFF0077FF)],
    ).createShader(badgeRect);

    canvas.drawCircle(
      const Offset(12.0, 12.0),
      10.5,
      Paint()
        ..shader = shader
        ..isAntiAlias = true,
    );

    canvas.drawPath(
      _pMark,
      Paint()
        ..color = const Color(0xFFFFFFFF)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.4
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..isAntiAlias = true,
    );

    canvas.drawCircle(
      const Offset(15.8, 16.6),
      1.4,
      Paint()
        ..color = const Color(0xFFFFFFFF)
        ..isAntiAlias = true,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
