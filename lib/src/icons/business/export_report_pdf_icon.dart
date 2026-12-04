import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial bi-tonal de exportación de reporte / estado de cuenta en PDF.
class ExportReportPdfIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final Color? secondaryColor;
  final String? semanticLabel;

  const ExportReportPdfIcon({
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
        (palette!.isDark ? palette.primary : const Color(0xFFE53935));

    return wrapWithSemantics(
      semanticLabel: semanticLabel,
      child: SizedBox(
        width: size,
        height: size,
        child: CustomPaint(
          size: Size(size, size),
          painter: _ExportReportPdfPainter(
            primaryColor: primary,
            accentColor: accent,
          ),
        ),
      ),
    );
  }
}

class _ExportReportPdfPainter extends CustomPainter {
  static final Path _docPath = Path()
    ..moveTo(12.2, 20.4)
    ..lineTo(5.6, 20.4)
    ..quadraticBezierTo(4.4, 20.4, 4.4, 19.2)
    ..lineTo(4.4, 4.6)
    ..quadraticBezierTo(4.4, 3.4, 5.6, 3.4)
    ..lineTo(13.0, 3.4)
    ..lineTo(17.6, 8.0)
    ..lineTo(17.6, 12.6);

  static final Path _foldPath = Path()
    ..moveTo(13.0, 3.4)
    ..lineTo(13.0, 7.2)
    ..quadraticBezierTo(13.0, 8.0, 13.8, 8.0)
    ..lineTo(17.6, 8.0);

  static final Path _arrowHeadPath = Path()
    ..moveTo(17.8, 14.8)
    ..lineTo(20.6, 17.5)
    ..lineTo(17.8, 20.2);

  final Color primaryColor;
  final Color accentColor;

  const _ExportReportPdfPainter({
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

    final accentStroke = Paint()
      ..color = accentColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.7
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    // Documento con esquina doblada
    canvas.drawPath(_docPath, primaryStroke);
    canvas.drawPath(_foldPath, primaryStroke..strokeWidth = 1.4);

    // Barras de reporte financiero dentro del documento
    canvas.drawLine(
      const Offset(7.6, 16.0),
      const Offset(7.6, 13.2),
      primaryStroke..strokeWidth = 1.6,
    );
    canvas.drawLine(
      const Offset(10.2, 16.0),
      const Offset(10.2, 10.8),
      primaryStroke,
    );
    canvas.drawLine(
      const Offset(12.8, 16.0),
      const Offset(12.8, 12.2),
      primaryStroke,
    );

    // Flecha de exportación saliendo hacia la derecha
    canvas.drawLine(
      const Offset(14.0, 17.5),
      const Offset(20.4, 17.5),
      accentStroke,
    );
    canvas.drawPath(_arrowHeadPath, accentStroke);
  }

  @override
  bool shouldRepaint(covariant _ExportReportPdfPainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.accentColor != accentColor;
}
