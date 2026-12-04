import 'package:flutter/widgets.dart';

import '../../utils/native_ui_helpers.dart';

/// Icono vectorial oficial de Supabase (colores oficiales de marca).
class SupabaseIcon extends StatelessWidget {
  final double size;
  final String? semanticLabel;

  const SupabaseIcon({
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
          painter: const _SupabasePainter(),
        ),
      ),
    );
  }
}

class _SupabasePainter extends CustomPainter {
  const _SupabasePainter();

  static final Path _lowerBolt = Path()
    ..moveTo(13.4, 21.4)
    ..cubicTo(12.9, 22.1, 11.8, 21.7, 11.8, 20.9)
    ..lineTo(11.8, 10.6)
    ..lineTo(19.9, 10.6)
    ..cubicTo(20.9, 10.6, 21.5, 11.7, 20.9, 12.5)
    ..close();

  static final Path _upperBolt = Path()
    ..moveTo(10.6, 2.6)
    ..cubicTo(11.1, 1.9, 12.2, 2.3, 12.2, 3.1)
    ..lineTo(12.2, 13.4)
    ..lineTo(4.1, 13.4)
    ..cubicTo(3.1, 13.4, 2.5, 12.3, 3.1, 11.5)
    ..close();

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    canvas.drawPath(
      _lowerBolt,
      Paint()
        ..color = const Color(0xFF3ECF8E)
        ..style = PaintingStyle.fill
        ..isAntiAlias = true,
    );

    canvas.drawPath(
      _upperBolt,
      Paint()
        ..color = const Color(0xFF249361)
        ..style = PaintingStyle.fill
        ..isAntiAlias = true,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
