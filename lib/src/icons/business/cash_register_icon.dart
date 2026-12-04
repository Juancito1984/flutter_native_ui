import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial bi-tonal de caja registradora / punto de venta (POS).
class CashRegisterIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final Color? secondaryColor;
  final String? semanticLabel;

  const CashRegisterIcon({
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
        (palette!.isDark ? palette.primary : const Color(0xFF2E7D32));

    return wrapWithSemantics(
      semanticLabel: semanticLabel,
      child: SizedBox(
        width: size,
        height: size,
        child: CustomPaint(
          size: Size(size, size),
          painter: _CashRegisterPainter(
            primaryColor: primary,
            accentColor: accent,
          ),
        ),
      ),
    );
  }
}

class _CashRegisterPainter extends CustomPainter {
  static final RRect _displayRRect = RRect.fromRectAndRadius(
    const Rect.fromLTWH(12.2, 3.5, 7.6, 4.0),
    const Radius.circular(1.0),
  );

  static final Path _consolePath = Path()
    ..moveTo(5.0, 9.2)
    ..lineTo(19.0, 9.2)
    ..lineTo(20.4, 15.2)
    ..lineTo(3.6, 15.2)
    ..close();

  static final RRect _drawerRRect = RRect.fromRectAndRadius(
    const Rect.fromLTWH(3.4, 15.2, 17.2, 5.0),
    const Radius.circular(1.3),
  );

  final Color primaryColor;
  final Color accentColor;

  const _CashRegisterPainter({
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

    final primaryFill = Paint()
      ..color = primaryColor
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final accentFill = Paint()
      ..color = accentColor.withValues(alpha: 0.16)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final accentStroke = Paint()
      ..color = accentColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    // Pantalla de importe superior y soporte
    canvas.drawRRect(_displayRRect, accentFill);
    canvas.drawRRect(_displayRRect, accentStroke);
    canvas.drawLine(
      const Offset(16.0, 7.5),
      const Offset(16.0, 9.2),
      primaryStroke,
    );

    // Cuerpo inclinado de teclado
    canvas.drawPath(_consolePath, primaryStroke);

    // Teclas del teclado numérico (2x3)
    const keyPoints = [
      Offset(7.4, 11.3),
      Offset(10.2, 11.3),
      Offset(13.0, 11.3),
      Offset(7.0, 13.3),
      Offset(9.9, 13.3),
      Offset(12.8, 13.3),
    ];
    for (final pt in keyPoints) {
      canvas.drawCircle(pt, 0.75, primaryFill);
    }

    // Tecla de cobro / total destacada
    canvas.drawLine(
      const Offset(16.0, 11.3),
      const Offset(16.6, 13.3),
      accentStroke..strokeWidth = 1.8,
    );

    // Cajón de efectivo inferior y manija
    canvas.drawRRect(_drawerRRect, primaryStroke);
    canvas.drawLine(
      const Offset(9.8, 17.7),
      const Offset(14.2, 17.7),
      accentStroke..strokeWidth = 1.6,
    );
  }

  @override
  bool shouldRepaint(covariant _CashRegisterPainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.accentColor != accentColor;
}
