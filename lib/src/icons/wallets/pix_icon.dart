import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import '../../utils/native_ui_helpers.dart';

/// Icono vectorial oficial de Pix Brasil (colores oficiales de marca).
class PixIcon extends StatelessWidget {
  final double size;
  final String? semanticLabel;

  const PixIcon({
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
          painter: const _PixPainter(),
        ),
      ),
    );
  }
}

class _PixPainter extends CustomPainter {
  const _PixPainter();

  static final RRect _petal = RRect.fromRectAndRadius(
    const Rect.fromLTWH(-3.6, -3.6, 7.2, 7.2),
    const Radius.circular(1.7),
  );

  static final Path _crossCut = Path()
    ..moveTo(5.6, 8.2)
    ..lineTo(9.8, 12.0)
    ..lineTo(5.6, 15.8)
    ..moveTo(18.4, 8.2)
    ..lineTo(14.2, 12.0)
    ..lineTo(18.4, 15.8);

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final fillPaint = Paint()
      ..color = const Color(0xFF32BCAD)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    const offsets = [
      Offset(12.0, 6.2),
      Offset(17.8, 12.0),
      Offset(12.0, 17.8),
      Offset(6.2, 12.0),
    ];

    for (final center in offsets) {
      canvas.save();
      canvas.translate(center.dx, center.dy);
      canvas.rotate(math.pi / 4);
      canvas.drawRRect(_petal, fillPaint);
      canvas.restore();
    }

    canvas.drawPath(
      _crossCut,
      Paint()
        ..color = const Color(0xFFFFFFFF)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.6
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..isAntiAlias = true,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
