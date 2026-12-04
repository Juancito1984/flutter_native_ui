import 'package:flutter/widgets.dart';

import '../../utils/native_ui_helpers.dart';

/// Icono vectorial oficial de Zelle (colores oficiales de marca).
class ZelleIcon extends StatelessWidget {
  final double size;
  final String? semanticLabel;

  const ZelleIcon({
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
          painter: const _ZellePainter(),
        ),
      ),
    );
  }
}

class _ZellePainter extends CustomPainter {
  const _ZellePainter();

  static final RRect _badgeRect = RRect.fromRectAndRadius(
    const Rect.fromLTWH(1.5, 1.5, 21.0, 21.0),
    const Radius.circular(4.8),
  );

  static final Path _zMark = Path()
    // Barra vertical superior e inferior
    ..moveTo(12.0, 4.4)
    ..lineTo(12.0, 6.8)
    ..moveTo(12.0, 17.2)
    ..lineTo(12.0, 19.6)
    // Trazo Z limpio
    ..moveTo(7.4, 7.2)
    ..lineTo(16.6, 7.2)
    ..lineTo(7.4, 16.8)
    ..lineTo(16.6, 16.8);

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    canvas.drawRRect(
      _badgeRect,
      Paint()
        ..color = const Color(0xFF6D1ED4)
        ..isAntiAlias = true,
    );

    canvas.drawPath(
      _zMark,
      Paint()
        ..color = const Color(0xFFFFFFFF)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.1
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..isAntiAlias = true,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
