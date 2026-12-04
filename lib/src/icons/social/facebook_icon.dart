import 'package:flutter/widgets.dart';

import '../../utils/native_ui_helpers.dart';

/// Icono vectorial oficial de Facebook.
class FacebookIcon extends StatelessWidget {
  final double size;
  final Color backgroundColor;
  final String? semanticLabel;

  const FacebookIcon({
    super.key,
    this.size = 24.0,
    this.backgroundColor = const Color(0xFF0866FF),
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
          painter: _FacebookIconPainter(bgColor: backgroundColor),
        ),
      ),
    );
  }
}

class _FacebookIconPainter extends CustomPainter {
  // Trazado oficial de Facebook (Simple Icons viewBox 24x24): círculo azul con "f" al ras inferior
  static final Path _fbOuterPath = Path()
    ..moveTo(9.101, 23.691)
    ..relativeLineTo(0.0, -7.98)
    ..lineTo(6.627, 15.711)
    ..relativeLineTo(0.0, -3.667)
    ..relativeLineTo(2.474, 0.0)
    ..relativeLineTo(0.0, -1.58)
    ..relativeCubicTo(0.0, -4.085, 1.848, -5.978, 5.858, -5.978)
    ..relativeCubicTo(0.401, 0.0, 0.955, 0.042, 1.468, 0.103)
    ..relativeArcToPoint(
      const Offset(1.141, 0.195),
      radius: const Radius.circular(8.68),
      clockwise: true,
    )
    ..relativeLineTo(0.0, 3.325)
    ..relativeArcToPoint(
      const Offset(-0.653, -0.036),
      radius: const Radius.circular(8.623),
      clockwise: false,
    )
    ..relativeArcToPoint(
      const Offset(-0.733, -0.009),
      radius: const Radius.circular(26.805),
      clockwise: false,
    )
    ..relativeCubicTo(-0.707, 0.0, -1.259, 0.096, -1.675, 0.309)
    ..relativeArcToPoint(
      const Offset(-0.679, 0.622),
      radius: const Radius.circular(1.686),
      clockwise: false,
    )
    ..relativeCubicTo(-0.258, 0.42, -0.374, 0.995, -0.374, 1.752)
    ..relativeLineTo(0.0, 1.297)
    ..relativeLineTo(3.919, 0.0)
    ..relativeLineTo(-0.386, 2.103)
    ..relativeLineTo(-0.287, 1.564)
    ..relativeLineTo(-3.246, 0.0)
    ..relativeLineTo(0.0, 8.245)
    ..cubicTo(19.396, 23.238, 24.0, 18.179, 24.0, 12.044)
    ..cubicTo(24.0, 5.417, 18.627, 0.044, 12.0, 0.044)
    ..cubicTo(5.373, 0.044, 0.0, 5.417, 0.0, 12.044)
    ..cubicTo(0.0, 17.672, 3.874, 22.394, 9.101, 23.691)
    ..close();

  final Color bgColor;

  const _FacebookIconPainter({required this.bgColor});

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    // Base circular blanca para la letra "f" (evita transparencias sobre fondos oscuros)
    final whitePaint = Paint()
      ..color = const Color(0xFFFFFFFF)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;
    canvas.drawCircle(const Offset(12.0, 12.044), 11.75, whitePaint);

    // Círculo azul oficial con recorte exacto de la "f" hasta el borde inferior
    final bgPaint = Paint()
      ..color = bgColor
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;
    canvas.drawPath(_fbOuterPath, bgPaint);
  }

  @override
  bool shouldRepaint(covariant _FacebookIconPainter oldDelegate) =>
      oldDelegate.bgColor != bgColor;
}
