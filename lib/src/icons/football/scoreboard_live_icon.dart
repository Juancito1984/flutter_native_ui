import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial bi-tonal de marcador deportivo en vivo con indicador de partido.
class ScoreboardLiveIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final Color? secondaryColor;
  final String? semanticLabel;

  const ScoreboardLiveIcon({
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
          painter: _ScoreboardLivePainter(
            primaryColor: primary,
            accentColor: accent,
          ),
        ),
      ),
    );
  }
}

class _ScoreboardLivePainter extends CustomPainter {
  static final RRect _boardRRect = RRect.fromRectAndRadius(
    const Rect.fromLTWH(2.8, 6.2, 18.4, 12.6),
    const Radius.circular(2.2),
  );

  static final RRect _livePillRRect = RRect.fromRectAndRadius(
    const Rect.fromLTWH(8.0, 3.0, 8.0, 3.2),
    const Radius.circular(1.2),
  );

  static final RRect _leftDigitBox = RRect.fromRectAndRadius(
    const Rect.fromLTWH(5.2, 8.8, 4.8, 7.4),
    const Radius.circular(1.0),
  );

  static final RRect _rightDigitBox = RRect.fromRectAndRadius(
    const Rect.fromLTWH(14.0, 8.8, 4.8, 7.4),
    const Radius.circular(1.0),
  );

  final Color primaryColor;
  final Color accentColor;

  const _ScoreboardLivePainter({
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
      ..color = accentColor
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final accentSoft = Paint()
      ..color = accentColor.withValues(alpha: 0.18)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final accentStroke = Paint()
      ..color = accentColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4
      ..isAntiAlias = true;

    // Cabecera "LIVE" superior
    canvas.drawRRect(_livePillRRect, accentSoft);
    canvas.drawRRect(_livePillRRect, accentStroke);
    canvas.drawCircle(const Offset(10.2, 4.6), 0.75, accentFill);
    canvas.drawLine(
      const Offset(12.0, 4.6),
      const Offset(14.2, 4.6),
      accentStroke..strokeWidth = 1.2,
    );

    // Tablero principal y paneles de goles (Local : Visitante)
    canvas.drawRRect(_boardRRect, primaryStroke);
    canvas.drawRRect(_leftDigitBox, primaryStroke..strokeWidth = 1.3);
    canvas.drawRRect(_rightDigitBox, primaryStroke);

    // Dos puntos separadores del marcador
    canvas.drawCircle(const Offset(12.0, 10.9), 0.85, accentFill);
    canvas.drawCircle(const Offset(12.0, 14.1), 0.85, accentFill);

    // Soporte inferior del tablero
    canvas.drawLine(
      const Offset(8.5, 21.0),
      const Offset(15.5, 21.0),
      primaryStroke..strokeWidth = 1.6,
    );
    canvas.drawLine(
      const Offset(12.0, 18.8),
      const Offset(12.0, 21.0),
      primaryStroke,
    );
  }

  @override
  bool shouldRepaint(covariant _ScoreboardLivePainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.accentColor != accentColor;
}
