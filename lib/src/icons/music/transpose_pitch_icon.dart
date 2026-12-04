import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial bi-tonal de transposición de tonalidad / semitonos para acordes.
class TransposePitchIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final Color? secondaryColor;
  final String? semanticLabel;

  const TransposePitchIcon({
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
        (palette!.isDark ? palette.primary : const Color(0xFF7B1FA2));

    return wrapWithSemantics(
      semanticLabel: semanticLabel,
      child: SizedBox(
        width: size,
        height: size,
        child: CustomPaint(
          size: Size(size, size),
          painter: _TransposePitchPainter(
            primaryColor: primary,
            accentColor: accent,
          ),
        ),
      ),
    );
  }
}

class _TransposePitchPainter extends CustomPainter {
  // Nota musical central-izquierda
  static final Path _noteStemPath = Path()
    ..moveTo(9.4, 15.8)
    ..lineTo(9.4, 6.4)
    ..lineTo(13.6, 5.4);

  // Flecha ascendente (subir tono)
  static final Path _upArrowPath = Path()
    ..moveTo(15.2, 8.2)
    ..lineTo(17.8, 5.4)
    ..lineTo(20.4, 8.2)
    ..moveTo(17.8, 5.4)
    ..lineTo(17.8, 11.2);

  // Flecha descendente (bajar tono)
  static final Path _downArrowPath = Path()
    ..moveTo(15.2, 16.0)
    ..lineTo(17.8, 18.8)
    ..lineTo(20.4, 16.0)
    ..moveTo(17.8, 18.8)
    ..lineTo(17.8, 13.0);

  final Color primaryColor;
  final Color accentColor;

  const _TransposePitchPainter({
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
      ..strokeWidth = 1.7
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    final primaryFill = Paint()
      ..color = primaryColor.withValues(alpha: 0.2)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final accentStroke = Paint()
      ..color = accentColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.65
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    // Cabeza y plica de la nota musical
    canvas.drawPath(_noteStemPath, primaryStroke);
    canvas.drawOval(
      const Rect.fromLTWH(4.4, 14.0, 5.2, 3.8),
      primaryFill,
    );
    canvas.drawOval(
      const Rect.fromLTWH(4.4, 14.0, 5.2, 3.8),
      primaryStroke,
    );

    // Flechas de subir / bajar tonalidad
    canvas.drawPath(_upArrowPath, accentStroke);
    canvas.drawPath(_downArrowPath, accentStroke);
  }

  @override
  bool shouldRepaint(covariant _TransposePitchPainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.accentColor != accentColor;
}
