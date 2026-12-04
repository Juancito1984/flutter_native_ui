import 'package:flutter/widgets.dart';

import '../../utils/native_ui_helpers.dart';

/// Icono vectorial oficial de LinkedIn.
class LinkedInIcon extends StatelessWidget {
  final double size;
  final Color backgroundColor;
  final String? semanticLabel;

  const LinkedInIcon({
    super.key,
    this.size = 24.0,
    this.backgroundColor = const Color(0xFF0A66C2),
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
          painter: _LinkedInIconPainter(bgColor: backgroundColor),
        ),
      ),
    );
  }
}

class _LinkedInIconPainter extends CustomPainter {
  static final RRect _bgRRect = RRect.fromRectAndRadius(
    const Rect.fromLTWH(0.0, 0.0, 24.0, 24.0),
    const Radius.circular(1.75),
  );

  // Letra "i" y "n" oficiales de LinkedIn en viewBox 24x24
  static final Path _glyphPath = Path()
    // "n"
    ..moveTo(20.447, 20.452)
    ..relativeLineTo(-3.554, 0.0)
    ..relativeLineTo(0.0, -5.569)
    ..relativeCubicTo(0.0, -1.328, -0.027, -3.037, -1.852, -3.037)
    ..relativeCubicTo(-1.853, 0.0, -2.136, 1.445, -2.136, 2.939)
    ..relativeLineTo(0.0, 5.667)
    ..lineTo(9.351, 20.452)
    ..lineTo(9.351, 9.0)
    ..relativeLineTo(3.414, 0.0)
    ..relativeLineTo(0.0, 1.561)
    ..relativeLineTo(0.046, 0.0)
    ..relativeCubicTo(0.477, -0.9, 1.637, -1.85, 3.37, -1.85)
    ..relativeCubicTo(3.601, 0.0, 4.267, 2.37, 4.267, 5.455)
    ..relativeLineTo(0.0, 6.286)
    ..close()
    // Punto de la "i"
    ..moveTo(5.337, 7.433)
    ..relativeCubicTo(-1.144, 0.0, -2.063, -0.926, -2.063, -2.065)
    ..relativeCubicTo(0.0, -1.138, 0.92, -2.063, 2.063, -2.063)
    ..relativeCubicTo(1.14, 0.0, 2.064, 0.925, 2.064, 2.063)
    ..relativeCubicTo(0.0, 1.139, -0.925, 2.065, -2.064, 2.065)
    ..close()
    // Tallo de la "i"
    ..moveTo(7.119, 20.452)
    ..lineTo(3.555, 20.452)
    ..lineTo(3.555, 9.0)
    ..relativeLineTo(3.564, 0.0)
    ..relativeLineTo(0.0, 11.452)
    ..close();

  final Color bgColor;

  const _LinkedInIconPainter({required this.bgColor});

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final bgPaint = Paint()
      ..color = bgColor
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    canvas.drawRRect(_bgRRect, bgPaint);

    final whitePaint = Paint()
      ..color = const Color(0xFFFFFFFF)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    canvas.drawPath(_glyphPath, whitePaint);
  }

  @override
  bool shouldRepaint(covariant _LinkedInIconPainter oldDelegate) =>
      oldDelegate.bgColor != bgColor;
}
