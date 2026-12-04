import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial bi-tonal de Cambio de Tema Claro / Oscuro (Sol / Luna).
class ThemeSunMoonIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final Color? secondaryColor;
  final String? semanticLabel;

  const ThemeSunMoonIcon({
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
          painter: _ThemeSunMoonPainter(
            primaryColor: primary,
            accentColor: accent,
          ),
        ),
      ),
    );
  }
}

class _ThemeSunMoonPainter extends CustomPainter {
  final Color primaryColor;
  final Color accentColor;

  const _ThemeSunMoonPainter({
    required this.primaryColor,
    required this.accentColor,
  });

  static final Path _darkHalf = Path()
    ..moveTo(12.0, 5.2)
    ..arcTo(
      const Rect.fromLTWH(5.2, 5.2, 13.6, 13.6),
      -math.pi / 2,
      math.pi,
      false,
    )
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
      ..isAntiAlias = true;

    canvas.drawCircle(const Offset(12.0, 12.0), 6.8, mainStroke);

    canvas.drawPath(
      _darkHalf,
      Paint()
        ..color = accentColor
        ..style = PaintingStyle.fill
        ..isAntiAlias = true,
    );

    // Rayos en la mitad izquierda (sol)
    for (final angle in [
      math.pi * 0.72,
      math.pi,
      math.pi * 1.28,
      -math.pi / 2,
      math.pi / 2,
    ]) {
      canvas.drawLine(
        Offset(12.0 + math.cos(angle) * 8.9, 12.0 + math.sin(angle) * 8.9),
        Offset(12.0 + math.cos(angle) * 10.4, 12.0 + math.sin(angle) * 10.4),
        mainStroke,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _ThemeSunMoonPainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.accentColor != accentColor;
}
