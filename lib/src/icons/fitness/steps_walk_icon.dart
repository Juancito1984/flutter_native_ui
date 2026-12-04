import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial bi-tonal de Pasos y Actividad Física (Huellas).
class StepsWalkIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final Color? secondaryColor;
  final String? semanticLabel;

  const StepsWalkIcon({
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
          painter: _StepsWalkPainter(
            primaryColor: primary,
            accentColor: accent,
          ),
        ),
      ),
    );
  }
}

class _StepsWalkPainter extends CustomPainter {
  final Color primaryColor;
  final Color accentColor;

  const _StepsWalkPainter({
    required this.primaryColor,
    required this.accentColor,
  });

  static final Path _leftForefoot = Path()
    ..moveTo(7.4, 4.0)
    ..cubicTo(5.6, 4.0, 4.5, 5.7, 4.8, 8.2)
    ..cubicTo(5.0, 9.8, 6.2, 10.5, 7.6, 10.5)
    ..cubicTo(9.0, 10.5, 10.0, 9.4, 9.9, 7.6)
    ..cubicTo(9.8, 5.4, 8.9, 4.0, 7.4, 4.0)
    ..close();

  static final Path _rightForefoot = Path()
    ..moveTo(16.6, 7.5)
    ..cubicTo(18.4, 7.5, 19.5, 9.2, 19.2, 11.7)
    ..cubicTo(19.0, 13.3, 17.8, 14.0, 16.4, 14.0)
    ..cubicTo(15.0, 14.0, 14.0, 12.9, 14.1, 11.1)
    ..cubicTo(14.2, 8.9, 15.1, 7.5, 16.6, 7.5)
    ..close();

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final primaryFill = Paint()
      ..color = primaryColor
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final accentFill = Paint()
      ..color = accentColor
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    canvas.drawPath(_leftForefoot, primaryFill);
    canvas.drawOval(const Rect.fromLTWH(5.6, 11.8, 3.8, 3.9), accentFill);

    canvas.drawPath(_rightForefoot, primaryFill);
    canvas.drawOval(const Rect.fromLTWH(14.6, 15.3, 3.8, 3.9), accentFill);
  }

  @override
  bool shouldRepaint(covariant _StepsWalkPainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.accentColor != accentColor;
}
