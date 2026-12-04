import 'package:flutter/widgets.dart';

import '../../utils/native_ui_helpers.dart';

/// Icono vectorial oficial de MODO Argentina (colores oficiales de marca).
class ModoIcon extends StatelessWidget {
  final double size;
  final String? semanticLabel;

  const ModoIcon({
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
          painter: const _ModoPainter(),
        ),
      ),
    );
  }
}

class _ModoPainter extends CustomPainter {
  const _ModoPainter();

  static final RRect _badgeRect = RRect.fromRectAndRadius(
    const Rect.fromLTWH(1.5, 1.5, 21.0, 21.0),
    const Radius.circular(5.0),
  );

  static final Path _mArcs = Path()
    ..moveTo(5.6, 16.0)
    ..lineTo(5.6, 10.3)
    ..cubicTo(5.6, 8.3, 8.8, 8.3, 12.0, 12.4)
    ..cubicTo(15.2, 8.3, 18.4, 8.3, 18.4, 10.3)
    ..lineTo(18.4, 16.0);

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    canvas.drawRRect(
      _badgeRect,
      Paint()
        ..color = const Color(0xFF00B67A)
        ..isAntiAlias = true,
    );

    canvas.drawPath(
      _mArcs,
      Paint()
        ..color = const Color(0xFFFFFFFF)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.3
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..isAntiAlias = true,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
