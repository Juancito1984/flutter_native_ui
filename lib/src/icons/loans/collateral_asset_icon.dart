import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial bi-tonal de bien dado en garantía o prenda de respaldo (auto/llave/casa protegida).
class CollateralAssetIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final Color? secondaryColor;
  final String? semanticLabel;

  const CollateralAssetIcon({
    super.key,
    this.size = 24.0,
    this.color,
    this.secondaryColor,
    this.semanticLabel,
  });

  @override
  Widget build(BuildContext context) {
    final palette = color == null ? NativeUiTheme.resolve(context) : null;

    final primary = color ??
        (palette!.isDark ? palette.onSurface : const Color(0xFF00695C));
    final accent = secondaryColor ?? const Color(0xFFFFB300);

    return wrapWithSemantics(
      semanticLabel: semanticLabel,
      child: SizedBox(
        width: size,
        height: size,
        child: CustomPaint(
          size: Size(size, size),
          painter: _CollateralAssetPainter(
            primaryColor: primary,
            accentColor: accent,
          ),
        ),
      ),
    );
  }
}

class _CollateralAssetPainter extends CustomPainter {
  final Color primaryColor;
  final Color accentColor;

  const _CollateralAssetPainter({
    required this.primaryColor,
    required this.accentColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final housePaint = Paint()
      ..color = primaryColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    final lockPaint = Paint()
      ..color = accentColor
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final lockShackle = Paint()
      ..color = accentColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4
      ..strokeCap = StrokeCap.round
      ..isAntiAlias = true;

    // Silueta de inmueble o patrimonio de respaldo (casa con techo)
    final housePath = Path()
      ..moveTo(2.5, 11.5)
      ..lineTo(10.5, 4.5)
      ..lineTo(18.5, 11.5)
      ..lineTo(16.5, 11.5)
      ..lineTo(16.5, 19.5)
      ..lineTo(4.5, 19.5)
      ..lineTo(4.5, 11.5)
      ..close();
    canvas.drawPath(housePath, housePaint);

    // Puerta de la casa
    final doorRRect = RRect.fromRectAndRadius(
      const Rect.fromLTWH(8.0, 14.0, 5.0, 5.5),
      const Radius.circular(1.0),
    );
    canvas.drawRRect(doorRRect, housePaint);

    // Candado de garantía prendaria sobrepuesto en la esquina inferior derecha
    // Grillete del candado
    final shacklePath = Path()
      ..addArc(const Rect.fromLTWH(16.0, 11.0, 4.0, 5.0), 3.14, 3.14);
    canvas.drawPath(shacklePath, lockShackle);

    // Cuerpo del candado
    final lockBody = RRect.fromRectAndRadius(
      const Rect.fromLTWH(15.0, 14.0, 6.0, 5.5),
      const Radius.circular(1.5),
    );
    canvas.drawRRect(lockBody, lockPaint);

    // Ojo de cerradura
    canvas.drawCircle(const Offset(18.0, 16.5), 0.7,
        Paint()..color = const Color(0xDD000000));
  }

  @override
  bool shouldRepaint(covariant _CollateralAssetPainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.accentColor != accentColor;
}
