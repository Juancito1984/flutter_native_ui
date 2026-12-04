import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial bi-tonal de Sueño y Descanso (Luna Creciente y Estrellas).
class SleepMoonIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final Color? secondaryColor;
  final String? semanticLabel;

  const SleepMoonIcon({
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
          painter: _SleepMoonPainter(
            primaryColor: primary,
            accentColor: accent,
          ),
        ),
      ),
    );
  }
}

class _SleepMoonPainter extends CustomPainter {
  final Color primaryColor;
  final Color accentColor;

  const _SleepMoonPainter({
    required this.primaryColor,
    required this.accentColor,
  });

  static final Path _moonPath = Path()
    ..moveTo(19.5, 14.8)
    ..cubicTo(17.9, 15.6, 16.0, 15.8, 14.2, 15.3)
    ..cubicTo(10.5, 14.3, 8.2, 10.6, 9.2, 6.9)
    ..cubicTo(9.6, 5.4, 10.4, 4.2, 11.6, 3.4)
    ..cubicTo(7.1, 3.7, 3.6, 7.5, 3.6, 12.1)
    ..cubicTo(3.6, 16.9, 7.5, 20.8, 12.3, 20.8)
    ..cubicTo(15.6, 20.8, 18.4, 18.9, 19.7, 16.1)
    ..cubicTo(19.9, 15.6, 19.8, 15.0, 19.5, 14.8)
    ..close();

  static final Path _bigStar = Path()
    ..moveTo(17.2, 4.0)
    ..cubicTo(17.2, 5.4, 18.2, 6.4, 19.6, 6.4)
    ..cubicTo(18.2, 6.4, 17.2, 7.4, 17.2, 8.8)
    ..cubicTo(17.2, 7.4, 16.2, 6.4, 14.8, 6.4)
    ..cubicTo(16.2, 6.4, 17.2, 5.4, 17.2, 4.0)
    ..close();

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    canvas.drawPath(
      _moonPath,
      Paint()
        ..color = primaryColor.withValues(alpha: 0.16)
        ..style = PaintingStyle.fill
        ..isAntiAlias = true,
    );

    canvas.drawPath(
      _moonPath,
      Paint()
        ..color = primaryColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.65
        ..strokeJoin = StrokeJoin.round
        ..isAntiAlias = true,
    );

    final accentFill = Paint()
      ..color = accentColor
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;
    canvas.drawPath(_bigStar, accentFill);
    canvas.drawCircle(const Offset(20.1, 10.6), 1.15, accentFill);
  }

  @override
  bool shouldRepaint(covariant _SleepMoonPainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.accentColor != accentColor;
}
