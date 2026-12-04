import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial bi-tonal de cuota vencida o mora (reloj con insignia de alerta).
class OverdueClockAlertIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final Color? secondaryColor;
  final String? semanticLabel;

  const OverdueClockAlertIcon({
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
        (palette!.isDark ? palette.error : const Color(0xFFD32F2F));

    return wrapWithSemantics(
      semanticLabel: semanticLabel,
      child: SizedBox(
        width: size,
        height: size,
        child: CustomPaint(
          size: Size(size, size),
          painter: _OverdueClockAlertPainter(
            primaryColor: primary,
            accentColor: accent,
          ),
        ),
      ),
    );
  }
}

class _OverdueClockAlertPainter extends CustomPainter {
  static const Rect _clockRect = Rect.fromLTWH(3.2, 3.2, 16.0, 16.0);

  final Color primaryColor;
  final Color accentColor;

  const _OverdueClockAlertPainter({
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
      ..color = accentColor.withValues(alpha: 0.18)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final accentStroke = Paint()
      ..color = accentColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.55
      ..strokeCap = StrokeCap.round
      ..isAntiAlias = true;

    // Arco del reloj dejando espacio limpio para la insignia de alerta
    canvas.drawArc(
      _clockRect,
      math.pi * 0.42,
      math.pi * 1.68,
      false,
      primaryStroke,
    );

    // Manecillas del reloj
    canvas.drawLine(
      const Offset(11.2, 7.2),
      const Offset(11.2, 11.2),
      primaryStroke,
    );
    canvas.drawLine(
      const Offset(11.2, 11.2),
      const Offset(14.0, 12.8),
      primaryStroke,
    );

    // Insignia circular de alerta de mora (!)
    const badgeCenter = Offset(17.4, 17.4);
    canvas.drawCircle(badgeCenter, 3.9, accentFill);
    canvas.drawCircle(badgeCenter, 3.9, accentStroke);
    canvas.drawLine(
      const Offset(17.4, 15.2),
      const Offset(17.4, 17.6),
      accentStroke..strokeWidth = 1.6,
    );
    canvas.drawCircle(
      const Offset(17.4, 19.3),
      0.75,
      Paint()
        ..color = accentColor
        ..style = PaintingStyle.fill,
    );
  }

  @override
  bool shouldRepaint(covariant _OverdueClockAlertPainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.accentColor != accentColor;
}
