import 'package:flutter/widgets.dart';

import '../../utils/native_ui_helpers.dart';

/// Icono vectorial oficial de Instagram.
class InstagramIcon extends StatelessWidget {
  final double size;
  final String? semanticLabel;

  const InstagramIcon({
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
          painter: const _InstagramIconPainter(),
        ),
      ),
    );
  }
}

class _InstagramIconPainter extends CustomPainter {
  const _InstagramIconPainter();

  static const Rect _bgRect = Rect.fromLTWH(1.5, 1.5, 21.0, 21.0);
  static final RRect _bgRRect =
      RRect.fromRectAndRadius(_bgRect, const Radius.circular(5.6));
  static final RRect _cameraRRect = RRect.fromRectAndRadius(
    const Rect.fromLTWH(5.2, 5.2, 13.6, 13.6),
    const Radius.circular(3.8),
  );

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final gradientPaint = Paint()
      ..shader = const RadialGradient(
        center: Alignment(-0.55, 1.05),
        radius: 1.48,
        stops: [0.0, 0.08, 0.45, 0.68, 0.96],
        colors: [
          Color(0xFFFDF497),
          Color(0xFFFDF497),
          Color(0xFFFD5949),
          Color(0xFFD6249F),
          Color(0xFF285AEB),
        ],
      ).createShader(_bgRect)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    canvas.drawRRect(_bgRRect, gradientPaint);

    final whiteStroke = Paint()
      ..color = const Color(0xFFFFFFFF)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.85
      ..isAntiAlias = true;

    canvas.drawRRect(_cameraRRect, whiteStroke);
    canvas.drawCircle(const Offset(12.0, 12.0), 3.35, whiteStroke);

    final dotPaint = Paint()
      ..color = const Color(0xFFFFFFFF)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;
    canvas.drawCircle(const Offset(15.65, 8.35), 1.0, dotPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
