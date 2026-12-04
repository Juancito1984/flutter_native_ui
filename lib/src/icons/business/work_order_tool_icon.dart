import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial bi-tonal de orden de trabajo o servicios técnicos realizados.
class WorkOrderToolIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final Color? secondaryColor;
  final String? semanticLabel;

  const WorkOrderToolIcon({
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
        (palette!.isDark ? palette.onSurface : const Color(0xFF455A64));
    final accent = secondaryColor ??
        (palette!.isDark ? palette.primary : const Color(0xFFFF9800));

    return wrapWithSemantics(
      semanticLabel: semanticLabel,
      child: SizedBox(
        width: size,
        height: size,
        child: CustomPaint(
          size: Size(size, size),
          painter: _WorkOrderToolPainter(
            primaryColor: primary,
            accentColor: accent,
          ),
        ),
      ),
    );
  }
}

class _WorkOrderToolPainter extends CustomPainter {
  final Color primaryColor;
  final Color accentColor;

  const _WorkOrderToolPainter({
    required this.primaryColor,
    required this.accentColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final boardPaint = Paint()
      ..color = primaryColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    final toolPaint = Paint()
      ..color = accentColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.8
      ..strokeCap = StrokeCap.round
      ..isAntiAlias = true;

    // Portapapeles / Tabla de órdenes
    final clipBoardRRect = RRect.fromRectAndRadius(
      const Rect.fromLTWH(4, 5, 16, 16),
      const Radius.circular(2.5),
    );
    canvas.drawRRect(clipBoardRRect, boardPaint);

    // Clip superior
    final clipRRect = RRect.fromRectAndRadius(
      const Rect.fromLTWH(8.5, 3, 7, 3.5),
      const Radius.circular(1.5),
    );
    canvas.drawRRect(clipRRect, boardPaint..style = PaintingStyle.fill);

    // Líneas de tareas / reporte
    final linePaint = Paint()
      ..color = primaryColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4
      ..strokeCap = StrokeCap.round;

    canvas.drawLine(
        const Offset(7.5, 10.0), const Offset(12.5, 10.0), linePaint);
    canvas.drawLine(
        const Offset(7.5, 13.0), const Offset(11.0, 13.0), linePaint);
    canvas.drawLine(
        const Offset(7.5, 16.0), const Offset(10.0, 16.0), linePaint);

    // Llave de trabajo / herramienta cruzada en esquina inferior derecha
    canvas.drawLine(
        const Offset(13.0, 18.0), const Offset(18.5, 12.5), toolPaint);
    // Boca de la llave
    final wrenchHead = Path()
      ..moveTo(16.8, 11.2)
      ..lineTo(19.5, 11.5)
      ..lineTo(19.8, 14.2);
    canvas.drawPath(wrenchHead, toolPaint);
  }

  @override
  bool shouldRepaint(covariant _WorkOrderToolPainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.accentColor != accentColor;
}
