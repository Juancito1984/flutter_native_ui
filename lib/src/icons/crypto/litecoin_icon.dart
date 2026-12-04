import 'package:flutter/widgets.dart';

import '../../utils/native_ui_helpers.dart';

/// Icono vectorial oficial de Litecoin (LTC).
class LitecoinIcon extends StatelessWidget {
  final double size;
  final String? semanticLabel;

  const LitecoinIcon({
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
          painter: const _LitecoinIconPainter(),
        ),
      ),
    );
  }
}

class _LitecoinIconPainter extends CustomPainter {
  const _LitecoinIconPainter();

  // Official Litecoin Simple Icons tilted Ł glyph (24x24 viewBox).
  static final Path _litecoinGlyphPath = Path()
    ..moveTo(11.7383, 3.6777)
    ..relativeLineTo(2.584, 0.0)
    ..relativeArcToPoint(
      const Offset(0.33, 0.4356),
      radius: const Radius.circular(0.3425),
      clockwise: true,
    )
    ..relativeLineTo(-2.0312, 6.918)
    ..relativeLineTo(1.9062, -0.582)
    ..relativeLineTo(-0.4082, 1.3847)
    ..relativeLineTo(-1.9238, 0.5605)
    ..relativeLineTo(-1.248, 4.213)
    ..relativeLineTo(6.6757, 0.0)
    ..relativeArcToPoint(
      const Offset(0.3282, 0.4374),
      radius: const Radius.circular(0.3425),
      clockwise: true,
    )
    ..relativeLineTo(-0.582, 2.0)
    ..relativeArcToPoint(
      const Offset(-0.4395, 0.3301),
      radius: const Radius.circular(0.4586),
      clockwise: true,
    )
    ..lineTo(6.7324, 19.375)
    ..relativeLineTo(1.7227, -5.8223)
    ..relativeLineTo(-1.9063, 0.5801)
    ..relativeLineTo(0.42, -1.3613)
    ..relativeLineTo(1.9101, -0.58)
    ..relativeLineTo(2.4219, -8.1798)
    ..relativeArcToPoint(
      const Offset(0.4375, -0.334),
      radius: const Radius.circular(0.4557),
      clockwise: true,
    )
    ..close();

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    canvas.translate(1.0, 1.0);
    canvas.scale(22.0 / 24.0, 22.0 / 24.0);

    final coinPaint = Paint()
      ..color = const Color(0xFF345D9D)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final glyphPaint = Paint()
      ..color = const Color(0xFFFFFFFF)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    canvas.drawCircle(const Offset(12.0, 12.0), 12.0, coinPaint);
    canvas.drawPath(_litecoinGlyphPath, glyphPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
