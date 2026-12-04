import 'package:flutter/widgets.dart';

import '../../utils/native_ui_helpers.dart';

/// Icono vectorial oficial de Meru.
class MeruIcon extends StatelessWidget {
  final double size;
  final String? semanticLabel;

  const MeruIcon({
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
          painter: const _MeruIconPainter(),
        ),
      ),
    );
  }
}

class _MeruIconPainter extends CustomPainter {
  const _MeruIconPainter();

  static final RRect _badgeRect = RRect.fromRectAndRadius(
    const Rect.fromLTWH(1.0, 1.0, 22.0, 22.0),
    const Radius.circular(4.8),
  );

  // Iconic centered smooth black wave "~".
  static final Path _wavePath = Path()
    ..moveTo(4.0, 11.42)
    ..cubicTo(6.65, 13.05, 9.35, 13.05, 12.0, 12.0)
    ..cubicTo(14.65, 10.95, 17.35, 10.95, 20.0, 12.58);

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final bgPaint = Paint()
      ..color = const Color(0xFFFFFFFF)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final borderPaint = Paint()
      ..color = const Color(0xFFCBD5E1)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.65
      ..isAntiAlias = true;

    final wavePaint = Paint()
      ..color = const Color(0xFF000000)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.85
      ..strokeCap = StrokeCap.butt
      ..isAntiAlias = true;

    canvas.drawRRect(_badgeRect, bgPaint);
    canvas.drawRRect(_badgeRect, borderPaint);
    canvas.drawPath(_wavePath, wavePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
