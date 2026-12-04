import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial bi-tonal de medidor de puntaje y calificación crediticia.
class CreditScoreGaugeIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final Color? secondaryColor;
  final String? semanticLabel;

  const CreditScoreGaugeIcon({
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
        (palette!.isDark ? palette.primary : const Color(0xFF2E7D32));

    return wrapWithSemantics(
      semanticLabel: semanticLabel,
      child: SizedBox(
        width: size,
        height: size,
        child: CustomPaint(
          size: Size(size, size),
          painter: _CreditScoreGaugePainter(
            primaryColor: primary,
            accentColor: accent,
          ),
        ),
      ),
    );
  }
}

class _CreditScoreGaugePainter extends CustomPainter {
  static const Rect _gaugeRect = Rect.fromLTWH(3.2, 6.4, 17.6, 17.6);

  final Color primaryColor;
  final Color accentColor;

  const _CreditScoreGaugePainter({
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
      ..strokeWidth = 1.8
      ..strokeCap = StrokeCap.round
      ..isAntiAlias = true;

    final accentStroke = Paint()
      ..color = accentColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0
      ..strokeCap = StrokeCap.round
      ..isAntiAlias = true;

    // Arco izquierdo/central del medidor
    canvas.drawArc(
      _gaugeRect,
      math.pi,
      math.pi * 0.62,
      false,
      primaryStroke,
    );

    // Segmento de calificación positiva (extremo derecho)
    canvas.drawArc(
      _gaugeRect,
      -math.pi * 0.34,
      math.pi * 0.34,
      false,
      accentStroke,
    );

    // Aguja apuntando a calificación óptima
    const pivot = Offset(12.0, 15.8);
    canvas.drawLine(
        pivot, const Offset(16.6, 11.4), accentStroke..strokeWidth = 1.75);
    canvas.drawCircle(
      pivot,
      1.6,
      Paint()
        ..color = primaryColor
        ..style = PaintingStyle.fill
        ..isAntiAlias = true,
    );

    // Línea base inferior del indicador
    canvas.drawLine(
      const Offset(4.4, 18.8),
      const Offset(19.6, 18.8),
      primaryStroke..strokeWidth = 1.4,
    );
  }

  @override
  bool shouldRepaint(covariant _CreditScoreGaugePainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.accentColor != accentColor;
}
