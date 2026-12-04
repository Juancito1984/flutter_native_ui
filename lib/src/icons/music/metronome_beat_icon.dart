import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial bi-tonal de metrónomo musical para tempo (BPM).
class MetronomeBeatIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final Color? secondaryColor;
  final String? semanticLabel;

  const MetronomeBeatIcon({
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
        (palette!.isDark ? palette.primary : const Color(0xFFE53935));

    return wrapWithSemantics(
      semanticLabel: semanticLabel,
      child: SizedBox(
        width: size,
        height: size,
        child: CustomPaint(
          size: Size(size, size),
          painter: _MetronomeBeatPainter(
            primaryColor: primary,
            accentColor: accent,
          ),
        ),
      ),
    );
  }
}

class _MetronomeBeatPainter extends CustomPainter {
  static final Path _bodyPath = Path()
    ..moveTo(9.4, 3.6)
    ..lineTo(14.6, 3.6)
    ..lineTo(18.6, 19.2)
    ..quadraticBezierTo(18.8, 20.4, 17.6, 20.4)
    ..lineTo(6.4, 20.4)
    ..quadraticBezierTo(5.2, 20.4, 5.4, 19.2)
    ..close();

  final Color primaryColor;
  final Color accentColor;

  const _MetronomeBeatPainter({
    required this.primaryColor,
    required this.accentColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final primaryFill = Paint()
      ..color = primaryColor.withValues(alpha: 0.1)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final primaryStroke = Paint()
      ..color = primaryColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    final accentStroke = Paint()
      ..color = accentColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.65
      ..strokeCap = StrokeCap.round
      ..isAntiAlias = true;

    final accentFill = Paint()
      ..color = accentColor
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    // Caja piramidal del metrónomo y base interior
    canvas.drawPath(_bodyPath, primaryFill);
    canvas.drawPath(_bodyPath, primaryStroke);
    canvas.drawLine(
      const Offset(6.8, 16.4),
      const Offset(17.2, 16.4),
      primaryStroke..strokeWidth = 1.4,
    );

    // Péndulo inclinado con pesa deslizante en color de acento
    canvas.drawLine(
      const Offset(12.0, 16.4),
      const Offset(17.6, 6.2),
      accentStroke,
    );
    canvas.drawCircle(const Offset(15.6, 9.8), 1.6, accentFill);
    canvas.drawCircle(
      const Offset(12.0, 16.4),
      1.1,
      Paint()
        ..color = primaryColor
        ..style = PaintingStyle.fill,
    );
  }

  @override
  bool shouldRepaint(covariant _MetronomeBeatPainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.accentColor != accentColor;
}
