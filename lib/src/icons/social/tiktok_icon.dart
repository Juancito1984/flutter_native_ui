import 'package:flutter/widgets.dart';

import '../../utils/native_ui_helpers.dart';

/// Icono vectorial oficial de TikTok (tricolor cian, magenta y blanco).
class TikTokIcon extends StatelessWidget {
  final double size;
  final String? semanticLabel;

  const TikTokIcon({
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
          painter: const _TikTokIconPainter(),
        ),
      ),
    );
  }
}

class _TikTokIconPainter extends CustomPainter {
  static final RRect _bgRRect = RRect.fromRectAndRadius(
    const Rect.fromLTWH(0.0, 0.0, 24.0, 24.0),
    const Radius.circular(5.2),
  );

  // Nota musical oficial de TikTok en viewBox 24x24
  static final Path _notePath = Path()
    ..moveTo(12.525, 0.02)
    ..relativeCubicTo(1.31, -0.02, 2.61, -0.01, 3.91, -0.02)
    ..relativeCubicTo(0.08, 1.53, 0.63, 3.09, 1.75, 4.17)
    ..relativeCubicTo(1.12, 1.11, 2.7, 1.62, 4.24, 1.79)
    ..relativeLineTo(0.0, 4.03)
    ..relativeCubicTo(-1.44, -0.05, -2.89, -0.35, -4.2, -0.97)
    ..relativeCubicTo(-0.57, -0.26, -1.1, -0.59, -1.62, -0.93)
    ..relativeCubicTo(-0.01, 2.92, 0.01, 5.84, -0.02, 8.75)
    ..relativeCubicTo(-0.08, 1.4, -0.54, 2.79, -1.35, 3.94)
    ..relativeCubicTo(-1.31, 1.92, -3.58, 3.17, -5.91, 3.21)
    ..relativeCubicTo(-1.43, 0.08, -2.86, -0.31, -4.08, -1.03)
    ..relativeCubicTo(-2.02, -1.19, -3.44, -3.37, -3.65, -5.71)
    ..relativeCubicTo(-0.02, -0.5, -0.03, -1.0, -0.01, -1.49)
    ..relativeCubicTo(0.18, -1.9, 1.12, -3.72, 2.58, -4.96)
    ..relativeCubicTo(1.66, -1.44, 3.98, -2.13, 6.15, -1.72)
    ..relativeCubicTo(0.02, 1.48, -0.04, 2.96, -0.04, 4.44)
    ..relativeCubicTo(-0.99, -0.32, -2.15, -0.23, -3.02, 0.37)
    ..relativeCubicTo(-0.63, 0.41, -1.11, 1.04, -1.36, 1.75)
    ..relativeCubicTo(-0.21, 0.51, -0.15, 1.07, -0.14, 1.61)
    ..relativeCubicTo(0.24, 1.64, 1.82, 3.02, 3.5, 2.87)
    ..relativeCubicTo(1.12, -0.01, 2.19, -0.66, 2.77, -1.61)
    ..relativeCubicTo(0.19, -0.33, 0.4, -0.67, 0.41, -1.06)
    ..relativeCubicTo(0.1, -1.79, 0.06, -3.57, 0.07, -5.36)
    ..relativeCubicTo(0.01, -4.03, -0.01, -8.05, 0.02, -12.07)
    ..close();

  const _TikTokIconPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final bgPaint = Paint()
      ..color = const Color(0xFF010101)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    canvas.drawRRect(_bgRRect, bgPaint);

    final cyanPaint = Paint()
      ..color = const Color(0xFF25F4EE)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final pinkPaint = Paint()
      ..color = const Color(0xFFFE2C55)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final whitePaint = Paint()
      ..color = const Color(0xFFFFFFFF)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    // Centrar la nota oficial con sus 3 capas desplazadas (cian, magenta, blanco)
    canvas.save();
    canvas.translate(3.3, 3.1);
    canvas.scale(0.73, 0.73);

    canvas.save();
    canvas.translate(-1.05, -0.8);
    canvas.drawPath(_notePath, cyanPaint);
    canvas.restore();

    canvas.save();
    canvas.translate(1.05, 0.8);
    canvas.drawPath(_notePath, pinkPaint);
    canvas.restore();

    canvas.drawPath(_notePath, whitePaint);
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
