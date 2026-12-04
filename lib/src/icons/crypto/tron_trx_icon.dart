import 'package:flutter/widgets.dart';

import '../../utils/native_ui_helpers.dart';

/// Icono vectorial oficial de TRON (TRX).
class TronTrxIcon extends StatelessWidget {
  final double size;
  final String? semanticLabel;

  const TronTrxIcon({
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
          painter: const _TronTrxIconPainter(),
        ),
      ),
    );
  }
}

class _TronTrxIconPainter extends CustomPainter {
  const _TronTrxIconPainter();

  // Official TRON faceted glyph (201x193 viewBox, evenOdd fill for crisp white wireframe).
  static final Path _tronGlyphPath = Path()
    ..fillType = PathFillType.evenOdd
    ..moveTo(157.045, 79.1207)
    ..cubicTo(151.528, 74.2165, 143.865, 66.7452, 137.658, 61.4579)
    ..lineTo(137.275, 61.228)
    ..cubicTo(136.662, 60.7682, 135.972, 60.3851, 135.244, 60.1169)
    ..cubicTo(120.225, 57.4349, 50.3402, 44.9061, 48.9992, 45.0594)
    ..cubicTo(48.6161, 45.0977, 48.2329, 45.251, 47.9264, 45.4425)
    ..lineTo(47.5816, 45.7107)
    ..cubicTo(47.1602, 46.1322, 46.8153, 46.6303, 46.6238, 47.205)
    ..lineTo(46.5471, 47.4349)
    ..lineTo(46.5471, 48.8908)
    ..cubicTo(54.4015, 69.887, 85.4743, 138.623, 91.6046, 154.791)
    ..cubicTo(91.9877, 155.902, 92.6774, 157.971, 93.9801, 158.086)
    ..lineTo(94.2866, 158.086)
    ..cubicTo(94.9762, 158.086, 97.9648, 154.293, 97.9648, 154.293)
    ..cubicTo(97.9648, 154.293, 151.336, 92.3008, 156.739, 85.7107)
    ..cubicTo(157.428, 84.9061, 158.041, 84.0249, 158.578, 83.1054)
    ..cubicTo(158.731, 82.3774, 158.654, 81.6494, 158.386, 80.9598)
    ..cubicTo(158.118, 80.2701, 157.62, 79.6188, 157.045, 79.1207)
    ..close()
    // Inner facet cutouts
    ..moveTo(111.605, 86.3621)
    ..lineTo(134.363, 68.2778)
    ..lineTo(147.735, 80.0786)
    ..close()
    ..moveTo(102.754, 85.1743)
    ..lineTo(63.5586, 54.3697)
    ..lineTo(127.007, 65.5958)
    ..close()
    ..moveTo(106.279, 93.2203)
    ..lineTo(146.394, 87.0134)
    ..lineTo(100.532, 140.002)
    ..close()
    ..moveTo(58.233, 57.4732)
    ..lineTo(99.4973, 90.9981)
    ..lineTo(93.5203, 140.04)
    ..close();

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final redPaint = Paint()
      ..color = const Color(0xFFFF060A)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final whitePaint = Paint()
      ..color = const Color(0xFFFFFFFF)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    canvas.drawCircle(const Offset(12.0, 12.0), 11.0, redPaint);

    // Map 201x193 glyph space cleanly centered inside the 22px circle.
    const fitScale = 22.0 / 201.0;
    canvas.translate(1.0, 12.0 - 96.3238 * fitScale);
    canvas.scale(fitScale, fitScale);
    canvas.drawPath(_tronGlyphPath, whitePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
