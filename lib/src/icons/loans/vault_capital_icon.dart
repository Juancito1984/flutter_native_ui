import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial bi-tonal de bóveda / caja fuerte de capital financiero.
class VaultCapitalIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final Color? secondaryColor;
  final String? semanticLabel;

  const VaultCapitalIcon({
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
        (palette!.isDark ? palette.primary : const Color(0xFFFFB300));

    return wrapWithSemantics(
      semanticLabel: semanticLabel,
      child: SizedBox(
        width: size,
        height: size,
        child: CustomPaint(
          size: Size(size, size),
          painter: _VaultCapitalPainter(
            primaryColor: primary,
            accentColor: accent,
          ),
        ),
      ),
    );
  }
}

class _VaultCapitalPainter extends CustomPainter {
  static final RRect _outerRRect = RRect.fromRectAndRadius(
    const Rect.fromLTWH(3.4, 3.6, 17.2, 16.0),
    const Radius.circular(2.4),
  );

  static final RRect _innerDoorRRect = RRect.fromRectAndRadius(
    const Rect.fromLTWH(6.0, 6.2, 12.0, 10.8),
    const Radius.circular(1.2),
  );

  final Color primaryColor;
  final Color accentColor;

  const _VaultCapitalPainter({
    required this.primaryColor,
    required this.accentColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final primaryFill = Paint()
      ..color = primaryColor.withValues(alpha: 0.1)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final primaryStroke = Paint()
      ..color = primaryColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    final accentFill = Paint()
      ..color = accentColor.withValues(alpha: 0.2)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final accentStroke = Paint()
      ..color = accentColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5
      ..strokeCap = StrokeCap.round
      ..isAntiAlias = true;

    // Estructura de la caja fuerte y puerta interior
    canvas.drawRRect(_outerRRect, primaryFill);
    canvas.drawRRect(_outerRRect, primaryStroke);
    canvas.drawRRect(_innerDoorRRect, primaryStroke..strokeWidth = 1.2);

    // Patas inferiores de la caja fuerte
    canvas.drawLine(
      const Offset(6.2, 19.6),
      const Offset(6.2, 21.0),
      primaryStroke..strokeWidth = 1.75,
    );
    canvas.drawLine(
      const Offset(17.8, 19.6),
      const Offset(17.8, 21.0),
      primaryStroke,
    );

    // Volante de combinación central en color de acento
    const dialCenter = Offset(12.0, 11.6);
    canvas.drawCircle(dialCenter, 3.0, accentFill);
    canvas.drawCircle(dialCenter, 3.0, accentStroke);
    canvas.drawLine(
      const Offset(12.0, 8.6),
      const Offset(12.0, 14.6),
      accentStroke..strokeWidth = 1.25,
    );
    canvas.drawLine(
      const Offset(9.0, 11.6),
      const Offset(15.0, 11.6),
      accentStroke,
    );
  }

  @override
  bool shouldRepaint(covariant _VaultCapitalPainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.accentColor != accentColor;
}
