import 'package:flutter/widgets.dart';

import '../../utils/native_ui_helpers.dart';

/// Icono vectorial oficial de VISA.
class VisaIcon extends StatelessWidget {
  final double size;
  final String? semanticLabel;

  const VisaIcon({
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
          painter: const _VisaIconPainter(),
        ),
      ),
    );
  }
}

class _VisaIconPainter extends CustomPainter {
  static final RRect _cardRRect = RRect.fromRectAndRadius(
    const Rect.fromLTWH(0.0, 4.0, 24.0, 16.0),
    const Radius.circular(3.0),
  );

  // Trazado oficial del logotipo wordmark "VISA" en viewBox 24x24
  static final Path _visaWordmarkPath = Path()
    ..fillType = PathFillType.evenOdd
    // V
    ..moveTo(9.112, 8.262)
    ..lineTo(5.97, 15.758)
    ..lineTo(3.92, 15.758)
    ..lineTo(2.374, 9.775)
    ..relativeCubicTo(-0.094, -0.368, -0.175, -0.503, -0.461, -0.658)
    ..cubicTo(1.447, 8.864, 0.677, 8.627, 0.0, 8.479)
    ..relativeLineTo(0.046, -0.217)
    ..relativeLineTo(3.3, 0.0)
    ..relativeArcToPoint(
      const Offset(0.894, 0.764),
      radius: const Radius.circular(0.904),
      clockwise: true,
    )
    ..relativeLineTo(0.817, 4.338)
    ..relativeLineTo(2.018, -5.102)
    ..close()
    // S
    ..moveTo(17.145, 13.311)
    ..relativeCubicTo(0.008, -1.979, -2.736, -2.088, -2.717, -2.972)
    ..relativeCubicTo(0.006, -0.269, 0.262, -0.555, 0.822, -0.628)
    ..relativeArcToPoint(
      const Offset(1.913, 0.336),
      radius: const Radius.circular(3.66),
      clockwise: true,
    )
    ..relativeLineTo(0.34, -1.59)
    ..relativeArcToPoint(
      const Offset(-1.814, -0.333),
      radius: const Radius.circular(5.207),
      clockwise: false,
    )
    ..relativeCubicTo(-1.917, 0.0, -3.266, 1.02, -3.278, 2.479)
    ..relativeCubicTo(-0.012, 1.079, 0.963, 1.68, 1.698, 2.04)
    ..relativeCubicTo(0.756, 0.367, 1.01, 0.603, 1.006, 0.931)
    ..relativeCubicTo(-0.005, 0.504, -0.602, 0.725, -1.16, 0.734)
    ..relativeCubicTo(-0.975, 0.015, -1.54, -0.263, -1.992, -0.473)
    ..relativeLineTo(-0.351, 1.642)
    ..relativeCubicTo(0.453, 0.208, 1.289, 0.39, 2.156, 0.398)
    ..relativeCubicTo(2.037, 0.0, 3.37, -1.006, 3.377, -2.564)
    ..close()
    // A (contorno exterior)
    ..moveTo(22.206, 15.758)
    ..lineTo(24.0, 15.758)
    ..relativeLineTo(-1.565, -7.496)
    ..relativeLineTo(-1.656, 0.0)
    ..relativeArcToPoint(
      const Offset(-0.826, 0.55),
      radius: const Radius.circular(0.883),
      clockwise: false,
    )
    ..relativeLineTo(-2.909, 6.946)
    ..relativeLineTo(2.036, 0.0)
    ..relativeLineTo(0.405, -1.12)
    ..relativeLineTo(2.488, 0.0)
    ..close()
    // A (triángulo interior)
    ..moveTo(20.043, 13.102)
    ..relativeLineTo(1.02, -2.815)
    ..relativeLineTo(0.588, 2.815)
    ..close()
    // I
    ..moveTo(11.883, 8.262)
    ..relativeLineTo(-1.603, 7.496)
    ..lineTo(8.34, 15.758)
    ..relativeLineTo(1.605, -7.496)
    ..close();

  const _VisaIconPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final bgPaint = Paint()
      ..color = const Color(0xFF1434CB)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    canvas.drawRRect(_cardRRect, bgPaint);

    final textPaint = Paint()
      ..color = const Color(0xFFFFFFFF)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    // Centrar wordmark oficial "VISA" con margen limpio dentro de la tarjeta
    canvas.save();
    canvas.translate(2.16, 2.16);
    canvas.scale(0.82, 0.82);
    canvas.drawPath(_visaWordmarkPath, textPaint);
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
