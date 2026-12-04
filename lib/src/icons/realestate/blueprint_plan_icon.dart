import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial bi-tonal de Plano Arquitectónico / Diseño de Planta.
class BlueprintPlanIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final Color? secondaryColor;
  final String? semanticLabel;

  const BlueprintPlanIcon({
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
          painter: _BlueprintPlanPainter(
            primaryColor: primary,
            accentColor: accent,
          ),
        ),
      ),
    );
  }
}

class _BlueprintPlanPainter extends CustomPainter {
  final Color primaryColor;
  final Color accentColor;

  const _BlueprintPlanPainter({
    required this.primaryColor,
    required this.accentColor,
  });

  static final RRect _sheet = RRect.fromRectAndRadius(
    const Rect.fromLTWH(3.5, 4.0, 17.0, 16.0),
    const Radius.circular(2.2),
  );

  static final Path _walls = Path()
    ..moveTo(3.5, 11.2)
    ..lineTo(11.0, 11.2)
    ..lineTo(11.0, 4.0)
    ..moveTo(14.5, 4.0)
    ..lineTo(14.5, 14.5)
    ..lineTo(20.5, 14.5)
    ..moveTo(10.5, 20.0)
    ..lineTo(10.5, 15.2);

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    canvas.drawRRect(
      _sheet,
      Paint()
        ..color = primaryColor.withValues(alpha: 0.1)
        ..style = PaintingStyle.fill
        ..isAntiAlias = true,
    );

    canvas.drawRRect(
      _sheet,
      Paint()
        ..color = primaryColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.7
        ..isAntiAlias = true,
    );

    canvas.drawPath(
      _walls,
      Paint()
        ..color = accentColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.55
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..isAntiAlias = true,
    );
  }

  @override
  bool shouldRepaint(covariant _BlueprintPlanPainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.accentColor != accentColor;
}
