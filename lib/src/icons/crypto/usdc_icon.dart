import 'package:flutter/widgets.dart';

import '../../utils/native_ui_helpers.dart';

/// Icono vectorial oficial de USD Coin (USDC).
class UsdcIcon extends StatelessWidget {
  final double size;
  final String? semanticLabel;

  const UsdcIcon({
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
          painter: const _UsdcIconPainter(),
        ),
      ),
    );
  }
}

class _UsdcIconPainter extends CustomPainter {
  const _UsdcIconPainter();

  // Official USDC emblem (viewBox 24x24, circle center (12,12) r=9, evenOdd).
  static final Path _usdcPath = Path()
    ..fillType = PathFillType.evenOdd
    // Outer coin circle
    ..addOval(Rect.fromCircle(center: const Offset(12.0, 12.0), radius: 9.0))
    // Dollar sign cutout
    ..moveTo(14.475, 13.422)
    ..relativeCubicTo(0.0, -1.31, -0.787, -1.76, -2.362, -1.946)
    ..relativeCubicTo(-1.125, -0.152, -1.35, -0.45, -1.35, -0.978)
    ..relativeCubicTo(0.0, -0.523, 0.377, -0.86, 1.125, -0.86)
    ..relativeCubicTo(0.675, 0.0, 1.052, 0.224, 1.237, 0.787)
    ..relativeCubicTo(0.04, 0.112, 0.152, 0.185, 0.265, 0.185)
    ..relativeLineTo(0.596, 0.0)
    ..relativeArcToPoint(
      const Offset(0.264, -0.259),
      radius: const Radius.circular(0.256),
      clockwise: false,
    )
    ..relativeLineTo(0.0, -0.039)
    ..relativeCubicTo(-0.152, -0.827, -0.827, -1.614, -1.687, -1.687)
    ..relativeLineTo(0.0, -0.827)
    ..relativeCubicTo(0.0, -0.152, -0.113, -0.265, -0.298, -0.298)
    ..relativeLineTo(-0.495, 0.0)
    ..relativeCubicTo(-0.152, 0.0, -0.293, 0.112, -0.332, 0.298)
    ..relativeLineTo(0.0, 0.827)
    ..relativeCubicTo(-1.125, 0.151, -1.873, 1.012, -1.873, 1.951)
    ..relativeCubicTo(0.0, 1.238, 0.748, 1.722, 2.323, 1.913)
    ..relativeCubicTo(1.052, 0.185, 1.39, 0.41, 1.39, 1.012)
    ..relativeCubicTo(0.0, 0.597, -0.53, 1.013, -1.238, 1.013)
    ..relativeCubicTo(-0.98, 0.0, -1.316, -0.416, -1.429, -0.979)
    ..relativeCubicTo(-0.034, -0.146, -0.146, -0.225, -0.259, -0.225)
    ..relativeLineTo(-0.641, 0.0)
    ..relativeArcToPoint(
      const Offset(-0.259, 0.264),
      radius: const Radius.circular(0.256),
      clockwise: false,
    )
    ..relativeLineTo(0.0, 0.04)
    ..relativeCubicTo(0.146, 0.934, 0.748, 1.575, 1.986, 1.76)
    ..relativeLineTo(0.0, 0.833)
    ..relativeCubicTo(0.0, 0.152, 0.112, 0.253, 0.298, 0.293)
    ..relativeLineTo(0.54, 0.0)
    ..relativeCubicTo(0.146, 0.0, 0.248, -0.102, 0.287, -0.293)
    ..relativeLineTo(0.0, -0.833)
    ..relativeCubicTo(1.125, -0.185, 1.912, -0.939, 1.912, -1.952)
    ..close()
    // Left curved bracket arc
    ..moveTo(8.213, 16.225)
    ..relativeArcToPoint(
      const Offset(1.875, 1.135),
      radius: const Radius.circular(5.6),
      clockwise: false,
    )
    ..relativeCubicTo(0.112, 0.079, 0.225, 0.225, 0.225, 0.338)
    ..relativeLineTo(0.0, 0.528)
    ..relativeCubicTo(0.0, 0.073, 0.0, 0.113, -0.04, 0.146)
    ..relativeCubicTo(-0.033, 0.152, -0.185, 0.225, -0.337, 0.152)
    ..relativeArcToPoint(
      const Offset(0.0, -12.864),
      radius: const Radius.circular(6.751),
      clockwise: true,
    )
    ..relativeCubicTo(0.04, -0.034, 0.112, -0.034, 0.152, -0.034)
    ..relativeCubicTo(0.152, 0.034, 0.225, 0.147, 0.225, 0.298)
    ..relativeLineTo(0.0, 0.524)
    ..relativeCubicTo(0.0, 0.19, -0.073, 0.303, -0.225, 0.376)
    ..relativeArcToPoint(
      const Offset(-3.336, 3.336),
      radius: const Radius.circular(5.55),
      clockwise: false,
    )
    ..relativeArcToPoint(
      const Offset(1.46, 6.065),
      radius: const Radius.circular(5.59),
      clockwise: false,
    )
    ..close()
    // Right curved bracket arc
    ..moveTo(13.727, 5.812)
    ..relativeCubicTo(0.034, -0.152, 0.186, -0.225, 0.338, -0.152)
    ..relativeArcToPoint(
      const Offset(4.387, 4.427),
      radius: const Radius.circular(6.8),
      clockwise: true,
    )
    ..relativeCubicTo(1.125, 3.56, -0.827, 7.352, -4.387, 8.477)
    ..relativeCubicTo(-0.04, 0.033, -0.113, 0.033, -0.152, 0.033)
    ..relativeCubicTo(-0.152, -0.033, -0.225, -0.146, -0.225, -0.298)
    ..relativeLineTo(0.0, -0.523)
    ..relativeCubicTo(0.0, -0.191, 0.073, -0.303, 0.225, -0.377)
    ..relativeArcToPoint(
      const Offset(3.335, -3.335),
      radius: const Radius.circular(5.55),
      clockwise: false,
    )
    ..relativeArcToPoint(
      const Offset(-3.335, -7.2),
      radius: const Radius.circular(5.585),
      clockwise: false,
    )
    ..relativeCubicTo(-0.113, -0.079, -0.225, -0.225, -0.225, -0.377)
    ..relativeLineTo(0.0, -0.523)
    ..relativeCubicTo(0.0, -0.079, 0.0, -0.113, 0.04, -0.152)
    ..close();

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    // Scale r=9 circle cleanly to r=11 centered at (12,12).
    canvas.translate(12.0, 12.0);
    canvas.scale(11.0 / 9.0, 11.0 / 9.0);
    canvas.translate(-12.0, -12.0);

    final whitePaint = Paint()
      ..color = const Color(0xFFFFFFFF)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final usdcBluePaint = Paint()
      ..color = const Color(0xFF2775CA)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    canvas.drawCircle(const Offset(12.0, 12.0), 8.6, whitePaint);
    canvas.drawPath(_usdcPath, usdcBluePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
