import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial bi-tonal de PostgreSQL / Base de Datos Relacional.
class PostgresDbIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final Color? secondaryColor;
  final String? semanticLabel;

  const PostgresDbIcon({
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
        color ?? (palette!.isDark ? palette.onSurface : const Color(0xFF336791));
    final accent = secondaryColor ??
        (palette!.isDark ? palette.primary : palette.secondary);

    return wrapWithSemantics(
      semanticLabel: semanticLabel,
      child: SizedBox(
        width: size,
        height: size,
        child: CustomPaint(
          size: Size(size, size),
          painter: _PostgresDbPainter(
            primaryColor: primary,
            accentColor: accent,
          ),
        ),
      ),
    );
  }
}

class _PostgresDbPainter extends CustomPainter {
  final Color primaryColor;
  final Color accentColor;

  const _PostgresDbPainter({
    required this.primaryColor,
    required this.accentColor,
  });

  static final Path _cylinder = Path()
    ..moveTo(4.5, 6.2)
    ..lineTo(4.5, 17.8)
    ..cubicTo(4.5, 19.6, 7.9, 20.8, 12.0, 20.8)
    ..cubicTo(16.1, 20.8, 19.5, 19.6, 19.5, 17.8)
    ..lineTo(19.5, 6.2);

  static final Path _midBand = Path()
    ..moveTo(4.5, 10.6)
    ..cubicTo(4.5, 12.2, 7.9, 13.3, 12.0, 13.3)
    ..cubicTo(16.1, 13.3, 19.5, 12.2, 19.5, 10.6);

  static final Path _elephantTrunk = Path()
    ..moveTo(10.0, 14.5)
    ..cubicTo(10.0, 12.2, 14.2, 12.2, 14.2, 14.8)
    ..cubicTo(14.2, 16.9, 12.8, 18.2, 12.2, 19.3);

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

    canvas.drawOval(const Rect.fromLTWH(4.5, 3.4, 15.0, 5.4), mainStroke);
    canvas.drawPath(_cylinder, mainStroke);
    canvas.drawPath(_midBand, mainStroke);

    canvas.drawPath(
      _elephantTrunk,
      Paint()
        ..color = accentColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.7
        ..strokeCap = StrokeCap.round
        ..isAntiAlias = true,
    );
  }

  @override
  bool shouldRepaint(covariant _PostgresDbPainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.accentColor != accentColor;
}
