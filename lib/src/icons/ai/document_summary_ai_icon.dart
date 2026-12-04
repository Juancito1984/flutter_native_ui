import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial bi-tonal de Resumen de Documentos con IA.
class DocumentSummaryAiIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final Color? secondaryColor;
  final String? semanticLabel;

  const DocumentSummaryAiIcon({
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
          painter: _DocumentSummaryAiPainter(
            primaryColor: primary,
            accentColor: accent,
          ),
        ),
      ),
    );
  }
}

class _DocumentSummaryAiPainter extends CustomPainter {
  final Color primaryColor;
  final Color accentColor;

  const _DocumentSummaryAiPainter({
    required this.primaryColor,
    required this.accentColor,
  });

  static final RRect _docRect = RRect.fromRectAndRadius(
    const Rect.fromLTWH(4.0, 3.0, 13.5, 18.0),
    const Radius.circular(2.4),
  );

  static final Path _lines = Path()
    ..moveTo(7.2, 8.2)
    ..lineTo(14.3, 8.2)
    ..moveTo(7.2, 12.0)
    ..lineTo(13.2, 12.0)
    ..moveTo(7.2, 15.8)
    ..lineTo(11.4, 15.8);

  static final Path _sparkle = Path()
    ..moveTo(19.0, 12.2)
    ..cubicTo(19.0, 14.1, 20.3, 15.4, 22.2, 15.4)
    ..cubicTo(20.3, 15.4, 19.0, 16.7, 19.0, 18.6)
    ..cubicTo(19.0, 16.7, 17.7, 15.4, 15.8, 15.4)
    ..cubicTo(17.7, 15.4, 19.0, 14.1, 19.0, 12.2)
    ..close();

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

    canvas.drawRRect(_docRect, mainStroke);
    canvas.drawPath(_lines, mainStroke);

    canvas.drawPath(
      _sparkle,
      Paint()
        ..color = accentColor
        ..style = PaintingStyle.fill
        ..isAntiAlias = true,
    );
  }

  @override
  bool shouldRepaint(covariant _DocumentSummaryAiPainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.accentColor != accentColor;
}
