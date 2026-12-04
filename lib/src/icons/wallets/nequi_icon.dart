import 'package:flutter/widgets.dart';

import '../../utils/native_ui_helpers.dart';

/// Icono vectorial oficial de Nequi Colombia (colores oficiales de marca).
class NequiIcon extends StatelessWidget {
  final double size;
  final String? semanticLabel;

  const NequiIcon({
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
          painter: const _NequiPainter(),
        ),
      ),
    );
  }
}

class _NequiPainter extends CustomPainter {
  const _NequiPainter();

  static final RRect _badgeRect = RRect.fromRectAndRadius(
    const Rect.fromLTWH(1.5, 1.5, 21.0, 21.0),
    const Radius.circular(5.0),
  );

  static final Path _nPath = Path()
    ..moveTo(8.3, 16.6)
    ..lineTo(8.3, 7.6)
    ..lineTo(16.2, 16.4)
    ..lineTo(16.2, 7.4);

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    canvas.drawRRect(
      _badgeRect,
      Paint()
        ..color = const Color(0xFF200020)
        ..isAntiAlias = true,
    );

    canvas.drawCircle(
      const Offset(5.7, 7.4),
      1.55,
      Paint()
        ..color = const Color(0xFFDA0081)
        ..isAntiAlias = true,
    );

    canvas.drawPath(
      _nPath,
      Paint()
        ..color = const Color(0xFFFFFFFF)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.25
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..isAntiAlias = true,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
