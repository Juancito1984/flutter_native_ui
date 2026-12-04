import 'package:flutter/widgets.dart';

import '../../utils/native_ui_helpers.dart';

/// Icono vectorial oficial de RedotPay.
class RedotPayIcon extends StatelessWidget {
  final double size;
  final String? semanticLabel;

  const RedotPayIcon({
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
          painter: const _RedotPayIconPainter(),
        ),
      ),
    );
  }
}

class _RedotPayIconPainter extends CustomPainter {
  const _RedotPayIconPainter();

  static final RRect _badgeRect = RRect.fromRectAndRadius(
    const Rect.fromLTWH(1.0, 1.0, 22.0, 22.0),
    const Radius.circular(4.8),
  );

  // Outer thick geometric white stylized "P" arch.
  static final Path _outerArchPath = Path()
    ..moveTo(4.15, 19.8)
    ..lineTo(4.15, 11.9)
    ..arcTo(
      Rect.fromCircle(center: const Offset(12.25, 11.9), radius: 8.1),
      3.141592653589793,
      4.71238898038469,
      false,
    )
    ..lineTo(10.55, 20.0)
    ..quadraticBezierTo(10.3, 20.0, 10.3, 19.75)
    ..lineTo(10.3, 16.6)
    ..quadraticBezierTo(10.3, 16.35, 10.55, 16.35)
    ..lineTo(12.25, 16.35)
    ..arcTo(
      Rect.fromCircle(center: const Offset(12.25, 11.9), radius: 4.45),
      1.5707963267948966,
      -4.71238898038469,
      false,
    )
    ..lineTo(7.8, 19.75)
    ..quadraticBezierTo(7.8, 20.0, 7.55, 20.0)
    ..lineTo(4.4, 20.0)
    ..quadraticBezierTo(4.15, 20.0, 4.15, 19.75)
    ..close();

  // Inner white rounded D-shaped counter droplet.
  static final Path _innerCorePath = Path()
    ..moveTo(10.3, 11.9)
    ..arcTo(
      Rect.fromCircle(center: const Offset(12.35, 11.9), radius: 2.05),
      3.141592653589793,
      4.71238898038469,
      false,
    )
    ..lineTo(10.52, 13.95)
    ..quadraticBezierTo(10.3, 13.95, 10.3, 13.73)
    ..close();

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final bgPaint = Paint()
      ..color = const Color(0xFFE41A37)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final whitePaint = Paint()
      ..color = const Color(0xFFFFFFFF)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    canvas.drawRRect(_badgeRect, bgPaint);
    canvas.drawPath(_outerArchPath, whitePaint);
    canvas.drawPath(_innerCorePath, whitePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
