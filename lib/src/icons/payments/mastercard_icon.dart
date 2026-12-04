import 'package:flutter/widgets.dart';

import '../../utils/native_ui_helpers.dart';

/// Icono vectorial oficial de Mastercard.
class MastercardIcon extends StatelessWidget {
  final double size;
  final String? semanticLabel;

  const MastercardIcon({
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
          painter: const _MastercardIconPainter(),
        ),
      ),
    );
  }
}

class _MastercardIconPainter extends CustomPainter {
  static final RRect _cardRRect = RRect.fromRectAndRadius(
    const Rect.fromLTWH(0.0, 4.0, 24.0, 16.0),
    const Radius.circular(3.0),
  );

  // Proporción oficial Mastercard: distancia entre centros / radio ≈ 1.24
  static const Offset _leftCenter = Offset(8.65, 12.0);
  static const Offset _rightCenter = Offset(15.35, 12.0);
  static const double _radius = 5.4;

  static final Path _leftClipPath = Path()
    ..addOval(Rect.fromCircle(center: _leftCenter, radius: _radius));

  const _MastercardIconPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final bgPaint = Paint()
      ..color = const Color(0xFF222222)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    canvas.drawRRect(_cardRRect, bgPaint);

    final redPaint = Paint()
      ..color = const Color(0xFFEB001B)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final yellowPaint = Paint()
      ..color = const Color(0xFFF79E1B)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final orangePaint = Paint()
      ..color = const Color(0xFFFF5F00)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    // Círculo rojo izquierdo
    canvas.drawCircle(_leftCenter, _radius, redPaint);

    // Círculo amarillo derecho
    canvas.drawCircle(_rightCenter, _radius, yellowPaint);

    // Intersección naranja oficial (#FF5F00)
    canvas.save();
    canvas.clipPath(_leftClipPath);
    canvas.drawCircle(_rightCenter, _radius, orangePaint);
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
