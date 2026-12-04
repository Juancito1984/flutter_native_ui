import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial bi-tonal de Nutrición Saludable (Manzana).
class NutritionAppleIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final Color? secondaryColor;
  final String? semanticLabel;

  const NutritionAppleIcon({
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
          painter: _NutritionApplePainter(
            primaryColor: primary,
            accentColor: accent,
          ),
        ),
      ),
    );
  }
}

class _NutritionApplePainter extends CustomPainter {
  final Color primaryColor;
  final Color accentColor;

  const _NutritionApplePainter({
    required this.primaryColor,
    required this.accentColor,
  });

  static final Path _appleBody = Path()
    ..moveTo(12.0, 7.6)
    ..cubicTo(13.6, 6.2, 16.6, 6.3, 18.2, 8.3)
    ..cubicTo(20.1, 10.6, 19.6, 15.6, 17.1, 19.1)
    ..cubicTo(15.9, 20.8, 14.2, 21.1, 12.8, 20.4)
    ..cubicTo(12.3, 20.1, 11.7, 20.1, 11.2, 20.4)
    ..cubicTo(9.8, 21.1, 8.1, 20.8, 6.9, 19.1)
    ..cubicTo(4.4, 15.6, 3.9, 10.6, 5.8, 8.3)
    ..cubicTo(7.4, 6.3, 10.4, 6.2, 12.0, 7.6)
    ..close();

  static final Path _leaf = Path()
    ..moveTo(12.2, 6.6)
    ..cubicTo(12.4, 4.1, 14.3, 2.7, 16.6, 2.9)
    ..cubicTo(16.4, 5.2, 14.5, 6.6, 12.2, 6.6)
    ..close();

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    canvas.drawPath(
      _appleBody,
      Paint()
        ..color = primaryColor.withValues(alpha: 0.14)
        ..style = PaintingStyle.fill
        ..isAntiAlias = true,
    );

    canvas.drawPath(
      _appleBody,
      Paint()
        ..color = primaryColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.65
        ..strokeJoin = StrokeJoin.round
        ..isAntiAlias = true,
    );

    canvas.drawLine(
      const Offset(12.0, 7.5),
      const Offset(11.3, 4.2),
      Paint()
        ..color = primaryColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.6
        ..strokeCap = StrokeCap.round
        ..isAntiAlias = true,
    );

    canvas.drawPath(
      _leaf,
      Paint()
        ..color = accentColor
        ..style = PaintingStyle.fill
        ..isAntiAlias = true,
    );
  }

  @override
  bool shouldRepaint(covariant _NutritionApplePainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.accentColor != accentColor;
}
