import 'package:flutter/widgets.dart';

import '../../utils/native_ui_helpers.dart';

/// Icono vectorial oficial de WhatsApp (burbuja de chat y auricular).
class WhatsAppIcon extends StatelessWidget {
  final double size;
  final String? semanticLabel;

  const WhatsAppIcon({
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
          painter: const _WhatsAppIconPainter(),
        ),
      ),
    );
  }
}

class _WhatsAppIconPainter extends CustomPainter {
  // Silueta exterior verde oficial de la burbuja de WhatsApp (viewBox 24x24)
  static final Path _bubbleFillPath = Path()
    ..moveTo(20.463, 3.488)
    ..arcToPoint(
      const Offset(12.05, 0.0),
      radius: const Radius.circular(11.815),
      clockwise: false,
    )
    ..cubicTo(5.495, 0.0, 0.16, 5.335, 0.157, 11.892)
    ..cubicTo(0.157, 13.988, 0.704, 16.034, 1.745, 17.837)
    ..lineTo(0.057, 24.0)
    ..lineTo(6.362, 22.346)
    ..relativeArcToPoint(
      const Offset(5.683, 1.448),
      radius: const Radius.circular(11.882),
      clockwise: false,
    )
    ..relativeLineTo(0.005, 0.0)
    ..relativeCubicTo(6.554, 0.0, 11.89, -5.335, 11.893, -11.893)
    ..relativeArcToPoint(
      const Offset(-3.48, -8.413),
      radius: const Radius.circular(11.821),
      clockwise: false,
    )
    ..close();

  // Contorno blanco oficial + auricular telefónico (Simple Icons viewBox 24x24)
  static final Path _whiteGlyphPath = Path()
    ..fillType = PathFillType.evenOdd
    // Auricular
    ..moveTo(17.472, 14.382)
    ..relativeCubicTo(-0.297, -0.149, -1.758, -0.867, -2.03, -0.967)
    ..relativeCubicTo(-0.273, -0.099, -0.471, -0.148, -0.67, 0.15)
    ..relativeCubicTo(-0.197, 0.297, -0.767, 0.966, -0.94, 1.164)
    ..relativeCubicTo(-0.173, 0.199, -0.347, 0.223, -0.644, 0.075)
    ..relativeCubicTo(-0.297, -0.15, -1.255, -0.463, -2.39, -1.475)
    ..relativeCubicTo(-0.883, -0.788, -1.48, -1.761, -1.653, -2.059)
    ..relativeCubicTo(-0.173, -0.297, -0.018, -0.458, 0.13, -0.606)
    ..relativeCubicTo(0.134, -0.133, 0.298, -0.347, 0.446, -0.52)
    ..relativeCubicTo(0.149, -0.174, 0.198, -0.298, 0.298, -0.497)
    ..relativeCubicTo(0.099, -0.198, 0.05, -0.371, -0.025, -0.52)
    ..relativeCubicTo(-0.075, -0.149, -0.669, -1.612, -0.916, -2.207)
    ..relativeCubicTo(-0.242, -0.579, -0.487, -0.5, -0.669, -0.51)
    ..relativeCubicTo(-0.173, -0.008, -0.371, -0.01, -0.57, -0.01)
    ..relativeCubicTo(-0.198, 0.0, -0.52, 0.074, -0.792, 0.372)
    ..relativeCubicTo(-0.272, 0.297, -1.04, 1.016, -1.04, 2.479)
    ..relativeCubicTo(0.0, 1.462, 1.065, 2.875, 1.213, 3.074)
    ..relativeCubicTo(0.149, 0.198, 2.096, 3.2, 5.077, 4.487)
    ..relativeCubicTo(0.709, 0.306, 1.262, 0.489, 1.694, 0.625)
    ..relativeCubicTo(0.712, 0.227, 1.36, 0.195, 1.871, 0.118)
    ..relativeCubicTo(0.571, -0.085, 1.758, -0.719, 2.006, -1.413)
    ..relativeCubicTo(0.248, -0.694, 0.248, -1.289, 0.173, -1.413)
    ..relativeCubicTo(-0.074, -0.124, -0.272, -0.198, -0.57, -0.347)
    ..close()
    // Anillo interior de la burbuja
    ..moveTo(12.051, 21.785)
    ..relativeLineTo(-0.004, 0.0)
    ..relativeArcToPoint(
      const Offset(-5.031, -1.378),
      radius: const Radius.circular(9.87),
      clockwise: true,
    )
    ..relativeLineTo(-0.361, -0.214)
    ..relativeLineTo(-3.741, 0.982)
    ..relativeLineTo(0.998, -3.648)
    ..relativeLineTo(-0.235, -0.374)
    ..relativeArcToPoint(
      const Offset(-1.51, -5.26),
      radius: const Radius.circular(9.86),
      clockwise: true,
    )
    ..relativeCubicTo(0.001, -5.45, 4.436, -9.884, 9.888, -9.884)
    ..relativeCubicTo(2.64, 0.0, 5.122, 1.03, 6.988, 2.898)
    ..relativeArcToPoint(
      const Offset(2.893, 6.994),
      radius: const Radius.circular(9.825),
      clockwise: true,
    )
    ..relativeCubicTo(-0.003, 5.45, -4.437, 9.884, -9.885, 9.884)
    ..close()
    // Contorno exterior de la burbuja
    ..moveTo(20.463, 3.488)
    ..arcToPoint(
      const Offset(12.05, 0.0),
      radius: const Radius.circular(11.815),
      clockwise: false,
    )
    ..cubicTo(5.495, 0.0, 0.16, 5.335, 0.157, 11.892)
    ..cubicTo(0.157, 13.988, 0.704, 16.034, 1.745, 17.837)
    ..lineTo(0.057, 24.0)
    ..lineTo(6.362, 22.346)
    ..relativeArcToPoint(
      const Offset(5.683, 1.448),
      radius: const Radius.circular(11.882),
      clockwise: false,
    )
    ..relativeLineTo(0.005, 0.0)
    ..relativeCubicTo(6.554, 0.0, 11.89, -5.335, 11.893, -11.893)
    ..relativeArcToPoint(
      const Offset(-3.48, -8.413),
      radius: const Radius.circular(11.821),
      clockwise: false,
    )
    ..close();

  const _WhatsAppIconPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final bgPaint = Paint()
      ..color = const Color(0xFF25D366)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final whitePaint = Paint()
      ..color = const Color(0xFFFFFFFF)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    // Burbuja verde exterior oficial (#25D366)
    canvas.save();
    canvas.translate(0.24, 0.24);
    canvas.scale(0.98, 0.98);
    canvas.drawPath(_bubbleFillPath, bgPaint);
    canvas.restore();

    // Anillo blanco oficial + auricular inset dentro de la burbuja verde
    // (visible con máximo contraste tanto en fondo claro como oscuro)
    canvas.save();
    canvas.translate(1.8, 1.8);
    canvas.scale(0.85, 0.85);
    canvas.drawPath(_whiteGlyphPath, whitePaint);
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
