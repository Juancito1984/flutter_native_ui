import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial bi-tonal de Exportar Excel / Hoja de Cálculo CSV.
class ExportExcelCsvIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final Color? secondaryColor;
  final String? semanticLabel;

  const ExportExcelCsvIcon({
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

    final primary =
        color ?? (palette!.isDark ? palette.onSurface : palette.primary);
    final accent = secondaryColor ??
        (palette!.isDark ? palette.primary : palette.secondary);

    return wrapWithSemantics(
      semanticLabel: semanticLabel,
      child: SizedBox(
        width: size,
        height: size,
        child: CustomPaint(
          size: Size(size, size),
          painter: _ExportExcelCsvPainter(
            primaryColor: primary,
            accentColor: accent,
          ),
        ),
      ),
    );
  }
}

class _ExportExcelCsvPainter extends CustomPainter {
  final Color primaryColor;
  final Color accentColor;

  const _ExportExcelCsvPainter({
    required this.primaryColor,
    required this.accentColor,
  });

  static final Path _sheetOutline = Path()
    ..moveTo(14.5, 4.0)
    ..lineTo(5.6, 4.0)
    ..cubicTo(4.5, 4.0, 3.6, 4.9, 3.6, 6.0)
    ..lineTo(3.6, 18.0)
    ..cubicTo(3.6, 19.1, 4.5, 20.0, 5.6, 20.0)
    ..lineTo(15.6, 20.0)
    ..cubicTo(16.7, 20.0, 17.6, 19.1, 17.6, 18.0)
    ..lineTo(17.6, 12.2);

  static final Path _gridLines = Path()
    ..moveTo(3.6, 9.2)
    ..lineTo(14.5, 9.2)
    ..moveTo(3.6, 14.5)
    ..lineTo(17.6, 14.5)
    ..moveTo(9.4, 9.2)
    ..lineTo(9.4, 20.0);

  static final Path _exportArrow = Path()
    ..moveTo(13.8, 10.2)
    ..lineTo(20.4, 3.6)
    ..moveTo(16.2, 3.6)
    ..lineTo(20.4, 3.6)
    ..lineTo(20.4, 7.8);

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final mainStroke = Paint()
      ..color = primaryColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.65
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    canvas.drawPath(_sheetOutline, mainStroke);
    canvas.drawPath(_gridLines, mainStroke..strokeWidth = 1.3);

    canvas.drawPath(
      _exportArrow,
      Paint()
        ..color = accentColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.9
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..isAntiAlias = true,
    );
  }

  @override
  bool shouldRepaint(covariant _ExportExcelCsvPainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.accentColor != accentColor;
}
