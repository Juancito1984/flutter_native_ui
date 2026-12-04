import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial bi-tonal de Llama de Calorías / Fuego Fitness.
class FlameKcalIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final Color? secondaryColor;
  final String? semanticLabel;

  const FlameKcalIcon({
    super.key,
    this.size = 24.0,
    this.color,
    this.secondaryColor,
    this.semanticLabel,
  });

  @override
  Widget build(BuildContext context) {
    final palette = color == null ? NativeUiTheme.resolve(context) : null;

    final primary = color ??
        (palette!.isDark ? palette.onSurface : const Color(0xFFFF5722));
    final goldAccent = secondaryColor ?? const Color(0xFFFFCA28);

    return wrapWithSemantics(
      semanticLabel: semanticLabel,
      child: SizedBox(
        width: size,
        height: size,
        child: CustomPaint(
          size: Size(size, size),
          painter: _FlameKcalIconPainter(
            primaryColor: primary,
            accentColor: goldAccent,
          ),
        ),
      ),
    );
  }
}

class _FlameKcalIconPainter extends CustomPainter {
  final Color primaryColor;
  final Color accentColor;

  const _FlameKcalIconPainter({
    required this.primaryColor,
    required this.accentColor,
  });

  static final Path _outerFlamePath = Path()
    ..moveTo(12.4, 2.5)
    ..cubicTo(16.8, 6.5, 19.2, 10.2, 19.2, 14.0)
    ..cubicTo(19.2, 18.2, 16.0, 21.3, 12.0, 21.3)
    ..cubicTo(8.0, 21.3, 4.8, 18.2, 4.8, 14.0)
    ..cubicTo(4.8, 11.2, 6.2, 8.6, 8.2, 6.8)
    ..cubicTo(8.0, 8.4, 8.8, 9.6, 9.8, 10.0)
    ..cubicTo(9.4, 7.2, 10.6, 4.5, 12.4, 2.5)
    ..close();

  static final Path _innerFlamePath = Path()
    ..moveTo(12.2, 11.0)
    ..cubicTo(14.3, 13.0, 15.2, 14.8, 15.2, 16.4)
    ..cubicTo(15.2, 18.4, 13.8, 19.7, 12.0, 19.7)
    ..cubicTo(10.2, 19.7, 8.8, 18.4, 8.8, 16.4)
    ..cubicTo(8.8, 14.6, 10.2, 12.8, 12.2, 11.0)
    ..close();

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final outerFillPaint = Paint()
      ..color = primaryColor.withValues(alpha: 0.14)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final outerStrokePaint = Paint()
      ..color = primaryColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.85
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    final innerFillPaint = Paint()
      ..color = accentColor
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    canvas.drawPath(_outerFlamePath, outerFillPaint);
    canvas.drawPath(_innerFlamePath, innerFillPaint);
    canvas.drawPath(_outerFlamePath, outerStrokePaint);
  }

  @override
  bool shouldRepaint(covariant _FlameKcalIconPainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.accentColor != accentColor;
}
