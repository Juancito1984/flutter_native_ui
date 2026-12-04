import 'package:flutter/widgets.dart';

import '../../utils/native_ui_helpers.dart';

/// Icono vectorial oficial de PayPal (monograma de 3 tonos).
class PayPalIcon extends StatelessWidget {
  final double size;
  final String? semanticLabel;

  const PayPalIcon({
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
          painter: const _PayPalIconPainter(),
        ),
      ),
    );
  }
}

class _PayPalIconPainter extends CustomPainter {
  // Monograma oficial de PayPal en viewBox (24, 42, 65.5, 76)
  // P posterior (#003087)
  static final Path _backPPath = Path()
    ..moveTo(48.418, 61.297)
    ..relativeArcToPoint(
      const Offset(2.885, -2.465),
      radius: const Radius.circular(2.924),
      clockwise: true,
    )
    ..relativeLineTo(18.291, 0.0)
    ..relativeCubicTo(2.167, 0.0, 4.187, 0.141, 6.034, 0.436)
    ..relativeArcToPoint(
      const Offset(2.99, 0.669),
      radius: const Radius.circular(25.35),
      clockwise: true,
    )
    ..relativeArcToPoint(
      const Offset(3.221, 1.283),
      radius: const Radius.circular(16.58),
      clockwise: true,
    )
    ..relativeCubicTo(0.918, -5.841, -0.004, -9.814, -3.163, -13.415)
    ..relativeCubicTo(-3.478, -3.96, -9.76, -5.66, -17.8, -5.66)
    ..lineTo(37.542, 42.145)
    ..relativeArcToPoint(
      const Offset(-3.298, 2.819),
      radius: const Radius.circular(3.342),
      clockwise: false,
    )
    ..relativeLineTo(-9.715, 61.613)
    ..relativeArcToPoint(
      const Offset(1.977, 2.315),
      radius: const Radius.circular(2.0),
      clockwise: false,
    )
    ..relativeLineTo(14.407, 0.0)
    ..relativeLineTo(3.617, -22.948)
    ..relativeLineTo(3.888, -24.647)
    ..close();

  // P frontal (#009CDE)
  static final Path _frontPPath = Path()
    ..moveTo(81.841, 61.218)
    ..relativeCubicTo(-0.071, 0.457, -0.15, 0.913, -0.239, 1.367)
    ..relativeCubicTo(-3.075, 15.798, -13.605, 21.262, -27.052, 21.262)
    ..relativeLineTo(-6.846, 0.0)
    ..relativeArcToPoint(
      const Offset(-3.286, 2.818),
      radius: const Radius.circular(3.327),
      clockwise: false,
    )
    ..relativeLineTo(-3.505, 22.225)
    ..relativeLineTo(-0.997, 6.305)
    ..relativeArcToPoint(
      const Offset(1.732, 2.027),
      radius: const Radius.circular(1.752),
      clockwise: false,
    )
    ..lineTo(53.79, 117.222)
    ..relativeArcToPoint(
      const Offset(2.885, -2.465),
      radius: const Radius.circular(2.923),
      clockwise: false,
    )
    ..relativeLineTo(0.118, -0.619)
    ..relativeLineTo(2.289, -14.504)
    ..relativeLineTo(0.145, -0.802)
    ..relativeArcToPoint(
      const Offset(2.887, -2.465),
      radius: const Radius.circular(2.922),
      clockwise: true,
    )
    ..relativeLineTo(1.817, 0.0)
    ..relativeCubicTo(11.763, 0.0, 20.973, -4.776, 23.665, -18.599)
    ..relativeCubicTo(1.121, -5.773, 0.54, -10.598, -2.43, -13.985)
    ..relativeArcToPoint(
      const Offset(-3.325, -2.565),
      radius: const Radius.circular(11.596),
      clockwise: false,
    )
    ..close();

  // Intersección oscura (#012169)
  static final Path _overlapPath = Path()
    ..moveTo(78.62, 59.937)
    ..relativeCubicTo(-0.47, -0.14, -0.953, -0.264, -1.452, -0.374)
    ..relativeArcToPoint(
      const Offset(-1.54, -0.29),
      radius: const Radius.circular(25.674),
      clockwise: false,
    )
    ..relativeCubicTo(-1.849, -0.302, -3.867, -0.443, -6.035, -0.443)
    ..relativeLineTo(-18.29, 0.0)
    ..relativeArcToPoint(
      const Offset(-2.885, 2.467),
      radius: const Radius.circular(2.915),
      clockwise: false,
    )
    ..lineTo(44.53, 85.948)
    ..relativeLineTo(-0.112, 0.717)
    ..relativeArcToPoint(
      const Offset(3.285, -2.818),
      radius: const Radius.circular(3.327),
      clockwise: true,
    )
    ..relativeLineTo(6.848, 0.0)
    ..relativeCubicTo(13.447, 0.0, 23.976, -5.462, 27.051, -21.262)
    ..relativeCubicTo(0.092, -0.467, 0.168, -0.92, 0.24, -1.367)
    ..relativeArcToPoint(
      const Offset(-2.53, -1.067),
      radius: const Radius.circular(16.607),
      clockwise: false,
    )
    ..relativeArcToPoint(
      const Offset(-0.692, -0.216),
      radius: const Radius.circular(26.858),
      clockwise: false,
    )
    ..close();

  const _PayPalIconPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    // Centrar viewBox (24, 42, 65.5, 76) dentro de 24x24 con margen uniforme
    const fitScale = 22.0 / 76.0;
    const xOffset = (24.0 - 65.5 * fitScale) / 2.0;
    canvas.translate(xOffset, 1.0);
    canvas.scale(fitScale, fitScale);
    canvas.translate(-24.0, -42.0);

    final darkBluePaint = Paint()
      ..color = const Color(0xFF003087)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final lightBluePaint = Paint()
      ..color = const Color(0xFF009CDE)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final overlapPaint = Paint()
      ..color = const Color(0xFF012169)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    canvas.drawPath(_backPPath, darkBluePaint);
    canvas.drawPath(_frontPPath, lightBluePaint);
    canvas.drawPath(_overlapPath, overlapPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
