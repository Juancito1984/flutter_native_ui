import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial bi-tonal de caja de repuestos e inventario de piezas técnicas.
class SparePartsBoxIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final Color? secondaryColor;
  final String? semanticLabel;

  const SparePartsBoxIcon({
    super.key,
    this.size = 24.0,
    this.color,
    this.secondaryColor,
    this.semanticLabel,
  });

  @override
  Widget build(BuildContext context) {
    final palette = (color == null || secondaryColor == null)
        ? NativeUiTheme.resolve(context)
        : null;

    final primary = color ??
        (palette!.isDark ? palette.onSurface : const Color(0xFF37474F));
    final accent = secondaryColor ??
        (palette!.isDark ? palette.primary : const Color(0xFFFB8C00));

    return wrapWithSemantics(
      semanticLabel: semanticLabel,
      child: SizedBox(
        width: size,
        height: size,
        child: CustomPaint(
          size: Size(size, size),
          painter: _SparePartsBoxPainter(
            primaryColor: primary,
            accentColor: accent,
          ),
        ),
      ),
    );
  }
}

class _SparePartsBoxPainter extends CustomPainter {
  static final RRect _boxBodyRRect = RRect.fromRectAndRadius(
    const Rect.fromLTWH(3.6, 10.6, 16.8, 9.6),
    const Radius.circular(1.8),
  );

  static final Path _lidLeftPath = Path()
    ..moveTo(3.6, 10.6)
    ..lineTo(5.6, 6.8)
    ..lineTo(10.0, 6.8);

  static final Path _lidRightPath = Path()
    ..moveTo(20.4, 10.6)
    ..lineTo(18.4, 6.8)
    ..lineTo(14.0, 6.8);

  final Color primaryColor;
  final Color accentColor;

  const _SparePartsBoxPainter({
    required this.primaryColor,
    required this.accentColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final primaryStroke = Paint()
      ..color = primaryColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    final accentFill = Paint()
      ..color = accentColor.withValues(alpha: 0.18)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final accentStroke = Paint()
      ..color = accentColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    // Caja de almacenamiento y aletas abiertas
    canvas.drawRRect(_boxBodyRRect, primaryStroke);
    canvas.drawPath(_lidLeftPath, primaryStroke);
    canvas.drawPath(_lidRightPath, primaryStroke);

    // Ranura / manija frontal de la caja
    canvas.drawLine(
      const Offset(9.4, 15.4),
      const Offset(14.6, 15.4),
      primaryStroke..strokeWidth = 1.5,
    );

    // Pieza / engranaje de repuesto sobresaliendo por arriba
    const gearCenter = Offset(12.0, 6.4);
    canvas.drawCircle(gearCenter, 2.6, accentFill);
    canvas.drawCircle(gearCenter, 2.6, accentStroke);
    canvas.drawCircle(
      gearCenter,
      0.85,
      Paint()
        ..color = accentColor
        ..style = PaintingStyle.fill,
    );

    // Dientes cardinales del engranaje
    canvas.drawLine(
        const Offset(12.0, 2.8), const Offset(12.0, 3.8), accentStroke);
    canvas.drawLine(
        const Offset(8.4, 6.4), const Offset(9.4, 6.4), accentStroke);
    canvas.drawLine(
        const Offset(14.6, 6.4), const Offset(15.6, 6.4), accentStroke);
  }

  @override
  bool shouldRepaint(covariant _SparePartsBoxPainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.accentColor != accentColor;
}
