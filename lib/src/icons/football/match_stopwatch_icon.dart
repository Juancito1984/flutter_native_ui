import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial bi-tonal de cronómetro deportivo para tiempo reglamentario y añadido.
class MatchStopwatchIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final Color? secondaryColor;
  final String? semanticLabel;

  const MatchStopwatchIcon({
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
        (palette!.isDark ? palette.primary : const Color(0xFF1E88E5));

    return wrapWithSemantics(
      semanticLabel: semanticLabel,
      child: SizedBox(
        width: size,
        height: size,
        child: CustomPaint(
          size: Size(size, size),
          painter: _MatchStopwatchPainter(
            primaryColor: primary,
            accentColor: accent,
          ),
        ),
      ),
    );
  }
}

class _MatchStopwatchPainter extends CustomPainter {
  final Color primaryColor;
  final Color accentColor;

  const _MatchStopwatchPainter({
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
      ..strokeWidth = 1.65
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    final accentFill = Paint()
      ..color = accentColor.withValues(alpha: 0.16)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final accentStroke = Paint()
      ..color = accentColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.65
      ..strokeCap = StrokeCap.round
      ..isAntiAlias = true;

    // Botón superior y pulsador lateral diagonal
    canvas.drawLine(
      const Offset(9.8, 3.0),
      const Offset(14.2, 3.0),
      primaryStroke,
    );
    canvas.drawLine(
      const Offset(12.0, 3.0),
      const Offset(12.0, 5.6),
      primaryStroke,
    );
    canvas.drawLine(
      const Offset(17.4, 7.6),
      const Offset(19.0, 6.0),
      primaryStroke,
    );

    // Cuerpo circular del cronómetro
    const center = Offset(12.0, 13.4);
    canvas.drawCircle(center, 7.5, primaryStroke);

    // Sector de tiempo transcurrido (12 en punto -> 3 en punto)
    canvas.drawArc(
      const Rect.fromLTWH(6.8, 8.2, 10.4, 10.4),
      -math.pi / 2,
      math.pi * 0.65,
      true,
      accentFill,
    );

    // Aguja y eje central
    canvas.drawLine(center, const Offset(15.2, 10.6), accentStroke);
    canvas.drawCircle(
      center,
      1.1,
      Paint()
        ..color = accentColor
        ..style = PaintingStyle.fill,
    );
  }

  @override
  bool shouldRepaint(covariant _MatchStopwatchPainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.accentColor != accentColor;
}
