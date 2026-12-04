import 'package:flutter/widgets.dart';

import '../../utils/native_ui_helpers.dart';

/// Icono vectorial oficial de OXXO Pay México (colores oficiales de marca).
class OxxoPayIcon extends StatelessWidget {
  final double size;
  final String? semanticLabel;

  const OxxoPayIcon({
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
          painter: const _OxxoPayPainter(),
        ),
      ),
    );
  }
}

class _OxxoPayPainter extends CustomPainter {
  const _OxxoPayPainter();

  static final RRect _badgeRect = RRect.fromRectAndRadius(
    const Rect.fromLTWH(1.5, 3.0, 21.0, 18.0),
    const Radius.circular(4.2),
  );

  static const Rect _centerBand = Rect.fromLTWH(1.5, 8.0, 21.0, 8.0);
  static const Rect _topStripe = Rect.fromLTWH(1.5, 6.2, 21.0, 1.5);
  static const Rect _bottomStripe = Rect.fromLTWH(1.5, 16.3, 21.0, 1.5);

  static final Path _payBars = Path()
    ..moveTo(5.6, 10.2)
    ..lineTo(13.4, 10.2)
    ..moveTo(5.6, 13.4)
    ..lineTo(10.5, 13.4);

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    canvas.save();
    canvas.clipRRect(_badgeRect);

    canvas.drawRect(
      const Rect.fromLTWH(1.5, 3.0, 21.0, 18.0),
      Paint()
        ..color = const Color(0xFFFFFFFF)
        ..isAntiAlias = true,
    );

    final yellowPaint = Paint()
      ..color = const Color(0xFFFFD200)
      ..isAntiAlias = true;
    canvas.drawRect(_topStripe, yellowPaint);
    canvas.drawRect(_bottomStripe, yellowPaint);

    canvas.drawRect(
      _centerBand,
      Paint()
        ..color = const Color(0xFFE30613)
        ..isAntiAlias = true,
    );

    canvas.drawPath(
      _payBars,
      Paint()
        ..color = const Color(0xFFFFFFFF)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5
        ..strokeCap = StrokeCap.round
        ..isAntiAlias = true,
    );

    canvas.drawCircle(
      const Offset(17.1, 12.0),
      2.1,
      Paint()
        ..color = const Color(0xFFFFD200)
        ..isAntiAlias = true,
    );

    canvas.restore();

    canvas.drawRRect(
      _badgeRect,
      Paint()
        ..color = const Color(0xFFE30613)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.0
        ..isAntiAlias = true,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
