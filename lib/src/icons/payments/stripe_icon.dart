import 'package:flutter/widgets.dart';

import '../../utils/native_ui_helpers.dart';

/// Icono vectorial oficial de Stripe (colores oficiales de marca).
class StripeIcon extends StatelessWidget {
  final double size;
  final String? semanticLabel;

  const StripeIcon({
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
          painter: const _StripePainter(),
        ),
      ),
    );
  }
}

class _StripePainter extends CustomPainter {
  const _StripePainter();

  static final RRect _badgeRect = RRect.fromRectAndRadius(
    const Rect.fromLTWH(1.5, 1.5, 21.0, 21.0),
    const Radius.circular(4.8),
  );

  // Logotipo geométrico "S" característico de Stripe
  static final Path _sPath = Path()
    ..moveTo(11.1, 9.2)
    ..cubicTo(11.1, 8.4, 11.8, 8.1, 12.9, 8.1)
    ..cubicTo(14.0, 8.1, 15.2, 8.5, 16.0, 9.0)
    ..lineTo(16.0, 6.2)
    ..cubicTo(15.0, 5.8, 13.9, 5.5, 12.8, 5.5)
    ..cubicTo(9.8, 5.5, 7.8, 7.1, 7.8, 9.5)
    ..cubicTo(7.8, 13.3, 13.1, 12.7, 13.1, 14.4)
    ..cubicTo(13.1, 15.2, 12.4, 15.6, 11.3, 15.6)
    ..cubicTo(10.0, 15.6, 8.7, 15.0, 7.7, 14.3)
    ..lineTo(7.7, 17.2)
    ..cubicTo(8.8, 17.8, 10.1, 18.2, 11.3, 18.2)
    ..cubicTo(14.5, 18.2, 16.4, 16.6, 16.4, 14.1)
    ..cubicTo(16.4, 10.2, 11.1, 10.8, 11.1, 9.2)
    ..close();

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    canvas.drawRRect(
      _badgeRect,
      Paint()
        ..color = const Color(0xFF635BFF)
        ..isAntiAlias = true,
    );

    canvas.drawPath(
      _sPath,
      Paint()
        ..color = const Color(0xFFFFFFFF)
        ..style = PaintingStyle.fill
        ..isAntiAlias = true,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
