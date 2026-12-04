import 'package:flutter/widgets.dart';

import '../../utils/native_ui_helpers.dart';

/// Icono vectorial oficial de Firebase (Llama de 3 colores).
class FirebaseIcon extends StatelessWidget {
  final double size;
  final String? semanticLabel;

  const FirebaseIcon({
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
          painter: const _FirebaseIconPainter(),
        ),
      ),
    );
  }
}

class _FirebaseIconPainter extends CustomPainter {
  const _FirebaseIconPainter();

  // Official Firebase logomark geometry (viewBox 0 0 108 136).
  static final Path _bottomOrangePath = Path()
    ..moveTo(33.7, 131.256)
    ..relativeArcToPoint(
      const Offset(18.23, 3.85),
      radius: const Radius.circular(53.8),
      largeArc: false,
      clockwise: false,
    )
    ..relativeArcToPoint(
      const Offset(24.418, -4.92),
      radius: const Radius.circular(53.6),
      largeArc: false,
      clockwise: false,
    )
    ..relativeArcToPoint(
      const Offset(-23.804, -14.947),
      radius: const Radius.circular(76.0),
      largeArc: false,
      clockwise: true,
    )
    ..arcToPoint(
      const Offset(33.7, 131.256),
      radius: const Radius.circular(40.76),
      largeArc: false,
      clockwise: true,
    )
    ..close();

  static final Path _leftYellowPath = Path()
    ..moveTo(52.542, 115.242)
    ..cubicTo(36.862, 100.74, 27.35, 79.75, 28.154, 56.729)
    ..relativeCubicTo(0.026, -0.748, 0.066, -1.495, 0.112, -2.242)
    ..relativeArcToPoint(
      const Offset(-21.206, 0.222),
      radius: const Radius.circular(40.6),
      largeArc: false,
      clockwise: false,
    )
    ..arcToPoint(
      const Offset(0.033, 79.465),
      radius: const Radius.circular(53.55),
      largeArc: false,
      clockwise: false,
    )
    ..relativeCubicTo(-0.812, 23.256, 13.262, 43.576, 33.665, 51.793)
    ..relativeArcToPoint(
      const Offset(18.844, -16.016),
      radius: const Radius.circular(40.7),
      largeArc: false,
      clockwise: false,
    )
    ..close();

  static final Path _innerOrangePath = Path()
    ..moveTo(52.543, 115.24)
    ..relativeArcToPoint(
      const Offset(6.113, -20.042),
      radius: const Radius.circular(40.36),
      largeArc: false,
      clockwise: false,
    )
    ..relativeCubicTo(0.677, -19.384, -12.354, -36.058, -30.39, -40.711)
    ..relativeArcToPoint(
      const Offset(-0.111, 2.241),
      radius: const Radius.circular(84.0),
      largeArc: false,
      clockwise: false,
    )
    ..relativeCubicTo(-0.804, 23.022, 8.708, 44.011, 24.388, 58.513)
    ..close();

  static final Path _redFlamePath = Path()
    ..moveTo(56.64, 0.0)
    ..cubicTo(46.366, 8.229, 38.255, 19.08, 33.348, 31.58)
    ..relativeArcToPoint(
      const Offset(-5.09, 22.911),
      radius: const Radius.circular(75.9),
      largeArc: false,
      clockwise: false,
    )
    ..relativeCubicTo(18.035, 4.653, 31.066, 21.328, 30.389, 40.712)
    ..relativeArcToPoint(
      const Offset(-6.113, 20.043),
      radius: const Radius.circular(40.45),
      largeArc: false,
      clockwise: true,
    )
    ..relativeArcToPoint(
      const Offset(23.804, 14.945),
      radius: const Radius.circular(75.9),
      largeArc: false,
      clockwise: false,
    )
    ..relativeCubicTo(17.838, -8.245, 30.493, -25.987, 31.226, -46.973)
    ..relativeCubicTo(0.475, -13.597, -4.75, -25.715, -12.131, -35.944)
    ..cubicTo(87.638, 36.456, 56.639, 0.0, 56.639, 0.0)
    ..close();

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    // Fit 108x136 viewBox centered inside 24x24 with clean margin.
    const fitScale = 22.0 / 136.0;
    const dx = (24.0 - 108.0 * fitScale) / 2.0;
    canvas.translate(dx, 1.0);
    canvas.scale(fitScale, fitScale);

    final orangePaint = Paint()
      ..color = const Color(0xFFFF9100)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final yellowPaint = Paint()
      ..color = const Color(0xFFFFC400)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final redPaint = Paint()
      ..color = const Color(0xFFDD2C00)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    canvas.drawPath(_bottomOrangePath, orangePaint);
    canvas.drawPath(_leftYellowPath, yellowPaint);
    canvas.drawPath(_innerOrangePath, orangePaint);
    canvas.drawPath(_redFlamePath, redPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
