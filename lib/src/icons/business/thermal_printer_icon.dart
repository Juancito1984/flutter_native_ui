import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial bi-tonal de impresora térmica POS para tickets y comprobantes.
class ThermalPrinterIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final Color? secondaryColor;
  final String? semanticLabel;

  const ThermalPrinterIcon({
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
        (palette!.isDark ? palette.primary : const Color(0xFF0288D1));

    return wrapWithSemantics(
      semanticLabel: semanticLabel,
      child: SizedBox(
        width: size,
        height: size,
        child: CustomPaint(
          size: Size(size, size),
          painter: _ThermalPrinterPainter(
            primaryColor: primary,
            accentColor: accent,
          ),
        ),
      ),
    );
  }
}

class _ThermalPrinterPainter extends CustomPainter {
  static final Path _ticketPath = Path()
    ..moveTo(7.4, 9.6)
    ..lineTo(7.4, 3.8)
    ..lineTo(8.9, 4.7)
    ..lineTo(10.5, 3.8)
    ..lineTo(12.0, 4.7)
    ..lineTo(13.5, 3.8)
    ..lineTo(15.1, 4.7)
    ..lineTo(16.6, 3.8)
    ..lineTo(16.6, 9.6);

  static final RRect _bodyRRect = RRect.fromRectAndRadius(
    const Rect.fromLTWH(3.4, 9.6, 17.2, 9.4),
    const Radius.circular(2.2),
  );

  final Color primaryColor;
  final Color accentColor;

  const _ThermalPrinterPainter({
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
      ..color = accentColor.withValues(alpha: 0.14)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final accentStroke = Paint()
      ..color = accentColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    final accentDot = Paint()
      ..color = accentColor
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    // Ticket térmico saliendo por la ranura superior
    canvas.drawPath(_ticketPath, accentFill);
    canvas.drawPath(_ticketPath, accentStroke);
    canvas.drawLine(
      const Offset(9.5, 6.4),
      const Offset(14.5, 6.4),
      accentStroke..strokeWidth = 1.25,
    );
    canvas.drawLine(
      const Offset(9.5, 8.1),
      const Offset(13.0, 8.1),
      accentStroke,
    );

    // Cuerpo compacto de la impresora POS
    canvas.drawRRect(_bodyRRect, primaryStroke);

    // Ranura frontal de alimentación y LED de estado
    canvas.drawLine(
      const Offset(6.5, 15.4),
      const Offset(17.5, 15.4),
      primaryStroke..strokeWidth = 1.4,
    );
    canvas.drawCircle(const Offset(17.2, 12.6), 1.05, accentDot);

    // Soportes / patas inferiores
    canvas.drawLine(
      const Offset(6.2, 19.2),
      const Offset(6.2, 20.5),
      primaryStroke..strokeWidth = 1.7,
    );
    canvas.drawLine(
      const Offset(17.8, 19.2),
      const Offset(17.8, 20.5),
      primaryStroke,
    );
  }

  @override
  bool shouldRepaint(covariant _ThermalPrinterPainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.accentColor != accentColor;
}
