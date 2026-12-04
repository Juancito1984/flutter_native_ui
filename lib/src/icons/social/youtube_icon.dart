import 'package:flutter/widgets.dart';

import '../../utils/native_ui_helpers.dart';

/// Icono vectorial oficial de YouTube.
class YouTubeIcon extends StatelessWidget {
  final double size;
  final String? semanticLabel;

  const YouTubeIcon({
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
          painter: const _YouTubeIconPainter(),
        ),
      ),
    );
  }
}

class _YouTubeIconPainter extends CustomPainter {
  const _YouTubeIconPainter();

  // Official YouTube logomark geometry (24x24 viewBox).
  static final Path _bgPath = Path()
    ..moveTo(23.498, 6.186)
    ..arcToPoint(
      const Offset(21.376, 4.05),
      radius: const Radius.circular(3.016),
      largeArc: false,
      clockwise: false,
    )
    ..cubicTo(19.505, 3.545, 12.0, 3.545, 12.0, 3.545)
    ..cubicTo(12.0, 3.545, 4.495, 3.545, 2.623, 4.05)
    ..arcToPoint(
      const Offset(0.502, 6.186),
      radius: const Radius.circular(3.017),
      largeArc: false,
      clockwise: false,
    )
    ..cubicTo(0.0, 8.07, 0.0, 12.0, 0.0, 12.0)
    ..cubicTo(0.0, 12.0, 0.0, 15.93, 0.502, 17.814)
    ..arcToPoint(
      const Offset(2.624, 19.95),
      radius: const Radius.circular(3.016),
      largeArc: false,
      clockwise: false,
    )
    ..cubicTo(4.495, 20.455, 12.0, 20.455, 12.0, 20.455)
    ..cubicTo(12.0, 20.455, 19.505, 20.455, 21.377, 19.95)
    ..arcToPoint(
      const Offset(23.499, 17.814),
      radius: const Radius.circular(3.015),
      largeArc: false,
      clockwise: false,
    )
    ..cubicTo(24.0, 15.93, 24.0, 12.0, 24.0, 12.0)
    ..cubicTo(24.0, 12.0, 24.0, 8.07, 23.498, 6.186)
    ..close();

  static final Path _playPath = Path()
    ..moveTo(9.545, 15.568)
    ..lineTo(9.545, 8.432)
    ..lineTo(15.818, 12.0)
    ..close();

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final bgPaint = Paint()
      ..color = const Color(0xFFFF0000)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final playPaint = Paint()
      ..color = const Color(0xFFFFFFFF)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    canvas.drawPath(_bgPath, bgPaint);
    canvas.drawPath(_playPath, playPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
