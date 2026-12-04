import 'package:flutter/widgets.dart';

import '../../utils/native_ui_helpers.dart';

/// Icono vectorial oficial de Bitcoin (BTC).
class BitcoinIcon extends StatelessWidget {
  final double size;
  final String? semanticLabel;

  const BitcoinIcon({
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
          painter: const _BitcoinIconPainter(),
        ),
      ),
    );
  }
}

class _BitcoinIconPainter extends CustomPainter {
  const _BitcoinIconPainter();

  // Official Bitcoin tilted B glyph (24x24 viewBox, evenOdd for inner counters).
  static final Path _bitcoinGlyphPath = Path()
    ..fillType = PathFillType.evenOdd
    ..moveTo(17.288, 10.291)
    ..relativeCubicTo(0.24, -1.59, -0.974, -2.45, -2.64, -3.03)
    ..relativeLineTo(0.54, -2.153)
    ..relativeLineTo(-1.315, -0.33)
    ..relativeLineTo(-0.525, 2.107)
    ..relativeCubicTo(-0.345, -0.087, -0.705, -0.167, -1.064, -0.25)
    ..relativeLineTo(0.526, -2.127)
    ..relativeLineTo(-1.32, -0.33)
    ..relativeLineTo(-0.54, 2.165)
    ..relativeCubicTo(-0.285, -0.067, -0.565, -0.132, -0.84, -0.2)
    ..relativeLineTo(-1.815, -0.45)
    ..relativeLineTo(-0.35, 1.407)
    ..relativeCubicTo(0.0, 0.0, 0.975, 0.225, 0.955, 0.236)
    ..relativeCubicTo(0.535, 0.136, 0.63, 0.486, 0.615, 0.766)
    ..relativeLineTo(-1.477, 5.92)
    ..relativeCubicTo(-0.075, 0.166, -0.24, 0.406, -0.614, 0.314)
    ..relativeCubicTo(0.015, 0.02, -0.96, -0.24, -0.96, -0.24)
    ..relativeLineTo(-0.66, 1.51)
    ..relativeLineTo(1.71, 0.426)
    ..relativeLineTo(0.93, 0.242)
    ..relativeLineTo(-0.54, 2.19)
    ..relativeLineTo(1.32, 0.327)
    ..relativeLineTo(0.54, -2.17)
    ..relativeCubicTo(0.36, 0.1, 0.705, 0.19, 1.05, 0.273)
    ..relativeLineTo(-0.51, 2.154)
    ..relativeLineTo(1.32, 0.33)
    ..relativeLineTo(0.545, -2.19)
    ..relativeCubicTo(2.24, 0.427, 3.93, 0.257, 4.64, -1.774)
    ..relativeCubicTo(0.57, -1.637, -0.03, -2.58, -1.217, -3.196)
    ..relativeCubicTo(0.854, -0.193, 1.5, -0.76, 1.68, -1.93)
    ..relativeLineTo(0.01, 0.0)
    ..close()
    // Lower inner counter
    ..moveTo(14.278, 14.511)
    ..relativeCubicTo(-0.404, 1.64, -3.157, 0.75, -4.05, 0.53)
    ..relativeLineTo(0.72, -2.9)
    ..relativeCubicTo(0.896, 0.23, 3.757, 0.67, 3.33, 2.37)
    ..close()
    // Upper inner counter
    ..moveTo(14.688, 10.271)
    ..relativeCubicTo(-0.37, 1.49, -2.662, 0.735, -3.405, 0.55)
    ..relativeLineTo(0.654, -2.64)
    ..relativeCubicTo(0.744, 0.18, 3.137, 0.524, 2.75, 2.084)
    ..relativeLineTo(0.0, 0.006)
    ..close();

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    canvas.translate(1.0, 1.0);
    canvas.scale(22.0 / 24.0, 22.0 / 24.0);

    final coinPaint = Paint()
      ..color = const Color(0xFFF7931A)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final glyphPaint = Paint()
      ..color = const Color(0xFFFFFFFF)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    canvas.drawCircle(const Offset(12.0, 12.0), 12.0, coinPaint);
    canvas.drawPath(_bitcoinGlyphPath, glyphPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
