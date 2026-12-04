import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial bi-tonal de guitarra acústica para alabanzas y acordes.
class GuitarAcousticIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final Color? secondaryColor;
  final String? semanticLabel;

  const GuitarAcousticIcon({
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
        (palette!.isDark ? palette.onSurface : const Color(0xFF5D4037));
    final accent = secondaryColor ??
        (palette!.isDark ? palette.primary : const Color(0xFFFFB300));

    return wrapWithSemantics(
      semanticLabel: semanticLabel,
      child: SizedBox(
        width: size,
        height: size,
        child: CustomPaint(
          size: Size(size, size),
          painter: _GuitarAcousticPainter(
            primaryColor: primary,
            accentColor: accent,
          ),
        ),
      ),
    );
  }
}

class _GuitarAcousticPainter extends CustomPainter {
  // Cuerpo de guitarra acústica en diagonal (abajo-izquierda)
  static final Path _bodyPath = Path()
    ..moveTo(11.6, 10.6)
    ..cubicTo(9.8, 9.2, 7.6, 10.2, 7.6, 12.2)
    ..cubicTo(5.2, 12.2, 3.2, 14.4, 3.6, 16.9)
    ..cubicTo(4.0, 19.2, 6.2, 20.6, 8.6, 20.4)
    ..cubicTo(11.0, 20.2, 12.2, 18.2, 12.0, 16.2)
    ..cubicTo(13.8, 16.2, 14.8, 14.2, 13.4, 12.4)
    ..close();

  // Clavijero en extremo superior derecho
  static final Path _headstockPath = Path()
    ..moveTo(17.2, 4.6)
    ..lineTo(19.6, 3.4)
    ..lineTo(20.6, 4.4)
    ..lineTo(19.4, 6.8);

  final Color primaryColor;
  final Color accentColor;

  const _GuitarAcousticPainter({
    required this.primaryColor,
    required this.accentColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final primaryFill = Paint()
      ..color = primaryColor.withValues(alpha: 0.14)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final primaryStroke = Paint()
      ..color = primaryColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    final accentFill = Paint()
      ..color = accentColor.withValues(alpha: 0.24)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final accentStroke = Paint()
      ..color = accentColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.45
      ..strokeCap = StrokeCap.round
      ..isAntiAlias = true;

    // Cuerpo de la guitarra
    canvas.drawPath(_bodyPath, primaryFill);
    canvas.drawPath(_bodyPath, primaryStroke);

    // Mástil y clavijero
    canvas.drawLine(
      const Offset(12.6, 11.4),
      const Offset(18.6, 5.4),
      primaryStroke..strokeWidth = 1.8,
    );
    canvas.drawPath(_headstockPath, primaryStroke..strokeWidth = 1.5);

    // Boca (soundhole) y puente en color de acento
    canvas.drawCircle(const Offset(9.5, 14.5), 1.65, accentFill);
    canvas.drawCircle(const Offset(9.5, 14.5), 1.65, accentStroke);
    canvas.drawLine(
      const Offset(6.2, 16.4),
      const Offset(7.8, 18.0),
      accentStroke..strokeWidth = 1.6,
    );
  }

  @override
  bool shouldRepaint(covariant _GuitarAcousticPainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.accentColor != accentColor;
}
