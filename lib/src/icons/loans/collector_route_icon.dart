import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial bi-tonal de ruta diaria de cobranza con paradas y destino.
class CollectorRouteIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final Color? secondaryColor;
  final String? semanticLabel;

  const CollectorRouteIcon({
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
          painter: _CollectorRoutePainter(
            primaryColor: primary,
            accentColor: accent,
          ),
        ),
      ),
    );
  }
}

class _CollectorRoutePainter extends CustomPainter {
  // Trayecto curvo en S conectando origen y destino
  static final Path _routePath = Path()
    ..moveTo(8.8, 17.8)
    ..lineTo(13.0, 17.8)
    ..cubicTo(15.6, 17.8, 15.6, 13.0, 12.2, 13.0)
    ..lineTo(9.4, 13.0)
    ..cubicTo(6.6, 13.0, 6.6, 8.4, 9.6, 8.4)
    ..lineTo(13.6, 8.4);

  // Pin de destino superior derecho
  static final Path _pinPath = Path()
    ..moveTo(17.4, 11.4)
    ..cubicTo(17.4, 11.4, 20.4, 8.5, 20.4, 6.3)
    ..arcToPoint(
      const Offset(14.4, 6.3),
      radius: const Radius.circular(3.0),
      clockwise: false,
    )
    ..cubicTo(14.4, 8.5, 17.4, 11.4, 17.4, 11.4)
    ..close();

  final Color primaryColor;
  final Color accentColor;

  const _CollectorRoutePainter({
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
      ..color = accentColor.withValues(alpha: 0.2)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final accentStroke = Paint()
      ..color = accentColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.55
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    // Trayecto de cobranza
    canvas.drawPath(_routePath, primaryStroke);

    // Nodo de origen (sucursal / inicio)
    canvas.drawCircle(const Offset(6.2, 17.8), 2.4, primaryStroke);
    canvas.drawCircle(
      const Offset(6.2, 17.8),
      0.85,
      Paint()
        ..color = primaryColor
        ..style = PaintingStyle.fill,
    );

    // Pin de cliente / parada destacada en destino
    canvas.drawPath(_pinPath, accentFill);
    canvas.drawPath(_pinPath, accentStroke);
    canvas.drawCircle(
      const Offset(17.4, 6.3),
      1.05,
      Paint()
        ..color = accentColor
        ..style = PaintingStyle.fill,
    );
  }

  @override
  bool shouldRepaint(covariant _CollectorRoutePainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.accentColor != accentColor;
}
