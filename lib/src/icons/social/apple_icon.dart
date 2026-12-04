import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial oficial de Apple (Manzana).
class AppleIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final String? semanticLabel;

  const AppleIcon({
    super.key,
    this.size = 24.0,
    this.color,
    this.semanticLabel,
  });

  @override
  Widget build(BuildContext context) {
    final activeColor = color ?? NativeUiTheme.resolve(context).onSurface;

    return wrapWithSemantics(
      semanticLabel: semanticLabel,
      child: SizedBox(
        width: size,
        height: size,
        child: CustomPaint(
          size: Size(size, size),
          painter: _ApplePainter(color: activeColor),
        ),
      ),
    );
  }
}

class _ApplePainter extends CustomPainter {
  // Cuerpo de la manzana (simétrico en lóbulos superiores/inferiores y mordida derecha)
  static final Path _bodyPath = Path()
    ..moveTo(12.1, 7.5)
    // Lóbulo superior derecho hasta esquina superior de la mordida
    ..cubicTo(13.4, 7.5, 14.6, 6.4, 16.2, 6.4)
    ..cubicTo(17.7, 6.4, 19.0, 7.3, 19.7, 8.7)
    // Mordida cóncava característica en el costado derecho
    ..cubicTo(18.2, 9.6, 17.3, 10.9, 17.3, 12.6)
    ..cubicTo(17.3, 14.3, 18.5, 15.6, 20.6, 16.0)
    // Costado inferior derecho hacia lóbulo inferior derecho
    ..cubicTo(19.8, 18.6, 18.1, 22.3, 16.1, 22.3)
    // Hendidura inferior hacia lóbulo inferior izquierdo
    ..cubicTo(14.6, 22.3, 13.7, 21.1, 12.1, 21.1)
    ..cubicTo(10.5, 21.1, 9.6, 22.3, 8.1, 22.3)
    // Costado izquierdo completo hacia lóbulo superior izquierdo y hendidura superior
    ..cubicTo(5.8, 22.3, 3.6, 17.5, 3.6, 12.3)
    ..cubicTo(3.6, 8.6, 5.4, 6.4, 8.0, 6.4)
    ..cubicTo(9.6, 6.4, 10.8, 7.5, 12.1, 7.5)
    ..close();

  // Hoja superior separada limpiamente del cuerpo sin solapamiento
  static final Path _leafPath = Path()
    ..moveTo(11.8, 5.9)
    ..cubicTo(11.6, 3.8, 13.6, 1.6, 16.1, 1.3)
    ..cubicTo(16.3, 3.4, 14.3, 5.7, 11.8, 5.9)
    ..close();

  final Color color;

  const _ApplePainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final applePaint = Paint()
      ..color = color
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    canvas.drawPath(_bodyPath, applePaint);
    canvas.drawPath(_leafPath, applePaint);
  }

  @override
  bool shouldRepaint(covariant _ApplePainter oldDelegate) =>
      oldDelegate.color != color;
}
