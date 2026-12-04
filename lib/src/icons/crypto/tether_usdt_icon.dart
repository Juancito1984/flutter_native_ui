import 'package:flutter/widgets.dart';

import '../../utils/native_ui_helpers.dart';

/// Icono vectorial oficial de Tether (USDT).
class TetherUsdtIcon extends StatelessWidget {
  final double size;
  final String? semanticLabel;

  const TetherUsdtIcon({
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
          painter: const _TetherUsdtIconPainter(),
        ),
      ),
    );
  }
}

class _TetherUsdtIconPainter extends CustomPainter {
  const _TetherUsdtIconPainter();

  // Official Tether outer diamond-hexagon backdrop (so the ₮ glyph stays crisp white).
  static final Path _shieldBgPath = Path()
    ..moveTo(23.9438, 11.0642)
    ..lineTo(12.1248, 22.389)
    ..relativeArcToPoint(
      const Offset(-0.2496, 0.0),
      radius: const Radius.circular(0.1803),
      clockwise: true,
    )
    ..lineTo(0.0562, 11.0635)
    ..relativeArcToPoint(
      const Offset(-0.0382, -0.2079),
      radius: const Radius.circular(0.1781),
      clockwise: true,
    )
    ..relativeLineTo(4.3762, -9.1921)
    ..relativeArcToPoint(
      const Offset(0.1626, -0.1026),
      radius: const Radius.circular(0.1767),
      clockwise: true,
    )
    ..relativeLineTo(14.8878, 0.0)
    ..relativeArcToPoint(
      const Offset(0.1612, 0.1032),
      radius: const Radius.circular(0.1768),
      clockwise: true,
    )
    ..relativeLineTo(4.3762, 9.1922)
    ..relativeArcToPoint(
      const Offset(-0.0382, 0.2079),
      radius: const Radius.circular(0.1782),
      clockwise: true,
    )
    ..close();

  // Official Tether Simple Icons SVG path (24x24 viewBox, evenOdd fill).
  static final Path _tetherPath = Path()
    ..fillType = PathFillType.evenOdd
    // Inner oval fill inside the ring
    ..moveTo(18.7538, 10.5176)
    ..relativeCubicTo(0.0, 0.6251, -2.2379, 1.1483, -5.2381, 1.2812)
    ..relativeLineTo(0.0028, 0.0007)
    ..relativeCubicTo(-0.0848, 0.0064, -0.5233, 0.0325, -1.5012, 0.0325)
    ..relativeCubicTo(-0.7778, 0.0, -1.33, -0.0233, -1.5237, -0.0325)
    ..relativeCubicTo(-3.0059, -0.1322, -5.2495, -0.6555, -5.2495, -1.2819)
    ..relativeCubicTo(0.0, -0.6264, 2.2436, -1.149, 5.2495, -1.2834)
    ..relativeLineTo(0.0, 2.0442)
    ..relativeCubicTo(0.1965, 0.0142, 0.7594, 0.0474, 1.5372, 0.0474)
    ..relativeCubicTo(0.9334, 0.0, 1.4008, -0.0389, 1.4849, -0.0466)
    ..lineTo(13.5157, 9.2356)
    ..relativeCubicTo(2.9994, 0.1337, 5.2381, 0.657, 5.2381, 1.282)
    ..close()
    // Outer hexagon contour
    ..addPath(_shieldBgPath, Offset.zero)
    // Cutout of the ₮ emblem & elliptical band
    ..moveTo(19.4658, 10.6604)
    ..relativeCubicTo(0.0, -0.8068, -2.5515, -1.4799, -5.9473, -1.6369)
    ..lineTo(13.5185, 7.195)
    ..relativeLineTo(4.186, 0.0)
    ..lineTo(17.7045, 4.4055)
    ..lineTo(6.3076, 4.4055)
    ..lineTo(6.3076, 7.195)
    ..relativeLineTo(4.1852, 0.0)
    ..relativeLineTo(0.0, 1.8286)
    ..relativeCubicTo(-3.4018, 0.1562, -5.9601, 0.83, -5.9601, 1.6376)
    ..relativeCubicTo(0.0, 0.8075, 2.5583, 1.4806, 5.9601, 1.6376)
    ..relativeLineTo(0.0, 5.8618)
    ..relativeLineTo(3.025, 0.0)
    ..relativeLineTo(0.0, -5.8639)
    ..relativeCubicTo(3.394, -0.1563, 5.948, -0.8295, 5.948, -1.6363)
    ..close();

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    canvas.translate(0.96, 0.96);
    canvas.scale(0.92, 0.92);

    final whitePaint = Paint()
      ..color = const Color(0xFFFFFFFF)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final tetherGreenPaint = Paint()
      ..color = const Color(0xFF50AF95)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    canvas.drawPath(_shieldBgPath, whitePaint);
    canvas.drawPath(_tetherPath, tetherGreenPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
