import 'package:flutter/widgets.dart';

import '../../utils/native_ui_helpers.dart';

/// Icono vectorial oficial de Wise (colores oficiales de marca).
class WiseIcon extends StatelessWidget {
  final double size;
  final String? semanticLabel;

  const WiseIcon({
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
          painter: const _WisePainter(),
        ),
      ),
    );
  }
}

class _WisePainter extends CustomPainter {
  const _WisePainter();

  static final RRect _badgeRect = RRect.fromRectAndRadius(
    const Rect.fromLTWH(1.5, 1.5, 21.0, 21.0),
    const Radius.circular(4.8),
  );

  // Bandera rápida geométrica de Wise
  static final Path _flagPath = Path()
    ..moveTo(8.1, 6.2)
    ..lineTo(17.9, 6.2)
    ..lineTo(13.6, 17.8)
    ..lineTo(11.3, 17.8)
    ..lineTo(14.7, 8.6)
    ..lineTo(9.4, 8.6)
    ..lineTo(11.1, 10.9)
    ..lineTo(8.4, 13.4)
    ..lineTo(12.2, 13.4)
    ..lineTo(11.4, 15.6)
    ..lineTo(5.8, 15.6)
    ..lineTo(8.5, 11.0)
    ..lineTo(6.1, 8.1)
    ..close();

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    canvas.drawRRect(
      _badgeRect,
      Paint()
        ..color = const Color(0xFF9FE870)
        ..isAntiAlias = true,
    );

    canvas.drawPath(
      _flagPath,
      Paint()
        ..color = const Color(0xFF163300)
        ..style = PaintingStyle.fill
        ..isAntiAlias = true,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
