import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial bi-tonal de insignia de tasa de interés porcentual (%).
class InterestRateBadgeIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final Color? secondaryColor;
  final String? semanticLabel;

  const InterestRateBadgeIcon({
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
        (palette!.isDark ? palette.primary : const Color(0xFF00897B));

    return wrapWithSemantics(
      semanticLabel: semanticLabel,
      child: SizedBox(
        width: size,
        height: size,
        child: CustomPaint(
          size: Size(size, size),
          painter: _InterestRateBadgePainter(
            primaryColor: primary,
            accentColor: accent,
          ),
        ),
      ),
    );
  }
}

class _InterestRateBadgePainter extends CustomPainter {
  // Insignia octogonal redondeada para tasas y porcentajes
  static final Path _badgePath = Path()
    ..moveTo(8.4, 3.2)
    ..lineTo(15.6, 3.2)
    ..lineTo(20.8, 8.4)
    ..lineTo(20.8, 15.6)
    ..lineTo(15.6, 20.8)
    ..lineTo(8.4, 20.8)
    ..lineTo(3.2, 15.6)
    ..lineTo(3.2, 8.4)
    ..close();

  final Color primaryColor;
  final Color accentColor;

  const _InterestRateBadgePainter({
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
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    final accentFill = Paint()
      ..color = accentColor.withValues(alpha: 0.14)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final accentStroke = Paint()
      ..color = accentColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.7
      ..strokeCap = StrokeCap.round
      ..isAntiAlias = true;

    // Contorno de insignia de tasa
    canvas.drawPath(_badgePath, accentFill);
    canvas.drawPath(_badgePath, primaryStroke);

    // Símbolo de porcentaje (%) en color de acento
    canvas.drawLine(
      const Offset(8.2, 15.8),
      const Offset(15.8, 8.2),
      accentStroke,
    );
    canvas.drawCircle(
        const Offset(9.2, 9.2), 1.5, accentStroke..strokeWidth = 1.45);
    canvas.drawCircle(const Offset(14.8, 14.8), 1.5, accentStroke);
  }

  @override
  bool shouldRepaint(covariant _InterestRateBadgePainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.accentColor != accentColor;
}
