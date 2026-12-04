import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial bi-tonal de calendario de cuotas y fechas de cobro programadas.
class CalendarSchedulePayIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final Color? secondaryColor;
  final String? semanticLabel;

  const CalendarSchedulePayIcon({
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
        (palette!.isDark ? palette.onSurface : const Color(0xFF0277BD));
    final accent = secondaryColor ??
        (palette!.isDark ? palette.primary : const Color(0xFF00E676));

    return wrapWithSemantics(
      semanticLabel: semanticLabel,
      child: SizedBox(
        width: size,
        height: size,
        child: CustomPaint(
          size: Size(size, size),
          painter: _CalendarSchedulePayPainter(
            primaryColor: primary,
            accentColor: accent,
          ),
        ),
      ),
    );
  }
}

class _CalendarSchedulePayPainter extends CustomPainter {
  final Color primaryColor;
  final Color accentColor;

  const _CalendarSchedulePayPainter({
    required this.primaryColor,
    required this.accentColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final calPaint = Paint()
      ..color = primaryColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    final checkPaint = Paint()
      ..color = accentColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.8
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    // Estructura de calendario
    final calRRect = RRect.fromRectAndRadius(
      const Rect.fromLTWH(3.5, 4.5, 17.0, 16.0),
      const Radius.circular(3.0),
    );
    canvas.drawRRect(calRRect, calPaint);

    // Argollas / pines superiores
    canvas.drawLine(const Offset(7.5, 2.5), const Offset(7.5, 5.5),
        calPaint..strokeWidth = 1.8);
    canvas.drawLine(const Offset(16.5, 2.5), const Offset(16.5, 5.5), calPaint);

    // Línea de cabecera del calendario
    canvas.drawLine(const Offset(3.5, 9.0), const Offset(20.5, 9.0),
        calPaint..strokeWidth = 1.4);

    // Días de cobro marcados con puntos
    canvas.drawCircle(
        const Offset(7.5, 12.5), 1.0, Paint()..color = primaryColor);
    canvas.drawCircle(
        const Offset(11.5, 12.5), 1.0, Paint()..color = primaryColor);
    canvas.drawCircle(
        const Offset(7.5, 16.5), 1.0, Paint()..color = primaryColor);

    // Cuota cobrada / pagada (marca de verificación destacada en la parte inferior derecha)
    final checkPath = Path()
      ..moveTo(12.5, 15.8)
      ..lineTo(14.8, 18.0)
      ..lineTo(19.0, 13.0);
    canvas.drawPath(checkPath, checkPaint);
  }

  @override
  bool shouldRepaint(covariant _CalendarSchedulePayPainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.accentColor != accentColor;
}
