import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial bi-tonal de Filtros y Controles Deslizantes.
class FilterSlidersIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final Color? secondaryColor;
  final String? semanticLabel;

  const FilterSlidersIcon({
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
          painter: _FilterSlidersPainter(
            primaryColor: primary,
            accentColor: accent,
          ),
        ),
      ),
    );
  }
}

class _FilterSlidersPainter extends CustomPainter {
  final Color primaryColor;
  final Color accentColor;

  const _FilterSlidersPainter({
    required this.primaryColor,
    required this.accentColor,
  });

  static final Path _rails = Path()
    ..moveTo(3.5, 6.5)
    ..lineTo(20.5, 6.5)
    ..moveTo(3.5, 12.0)
    ..lineTo(20.5, 12.0)
    ..moveTo(3.5, 17.5)
    ..lineTo(20.5, 17.5);

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    canvas.drawPath(
      _rails,
      Paint()
        ..color = primaryColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.75
        ..strokeCap = StrokeCap.round
        ..isAntiAlias = true,
    );

    final knobFill = Paint()
      ..color = accentColor
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    canvas.drawCircle(const Offset(8.2, 6.5), 2.3, knobFill);
    canvas.drawCircle(const Offset(15.8, 12.0), 2.3, knobFill);
    canvas.drawCircle(const Offset(10.0, 17.5), 2.3, knobFill);
  }

  @override
  bool shouldRepaint(covariant _FilterSlidersPainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.accentColor != accentColor;
}
