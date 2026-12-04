import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial bi-tonal de llaves eliminatorias de torneo / campeonato.
class TournamentBracketIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final Color? secondaryColor;
  final String? semanticLabel;

  const TournamentBracketIcon({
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
        (palette!.isDark ? palette.primary : const Color(0xFFFFB300));

    return wrapWithSemantics(
      semanticLabel: semanticLabel,
      child: SizedBox(
        width: size,
        height: size,
        child: CustomPaint(
          size: Size(size, size),
          painter: _TournamentBracketPainter(
            primaryColor: primary,
            accentColor: accent,
          ),
        ),
      ),
    );
  }
}

class _TournamentBracketPainter extends CustomPainter {
  static final Path _bracketsPath = Path()
    // Llave superior izquierda
    ..moveTo(3.2, 5.0)
    ..lineTo(8.4, 5.0)
    ..lineTo(8.4, 9.6)
    ..lineTo(3.2, 9.6)
    // Llave inferior izquierda
    ..moveTo(3.2, 14.4)
    ..lineTo(8.4, 14.4)
    ..lineTo(8.4, 19.0)
    ..lineTo(3.2, 19.0)
    // Semifinal hacia final
    ..moveTo(8.4, 7.3)
    ..lineTo(14.0, 7.3)
    ..lineTo(14.0, 16.7)
    ..lineTo(8.4, 16.7);

  static final Path _winnerPath = Path()
    ..moveTo(14.0, 12.0)
    ..lineTo(17.2, 12.0);

  final Color primaryColor;
  final Color accentColor;

  const _TournamentBracketPainter({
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
      ..color = accentColor.withValues(alpha: 0.2)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final accentStroke = Paint()
      ..color = accentColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    // Ramas de cuartos y semifinales
    canvas.drawPath(_bracketsPath, primaryStroke);

    // Línea al campeón y medalla/nodo ganador
    canvas.drawPath(_winnerPath, accentStroke);
    canvas.drawCircle(const Offset(19.2, 12.0), 2.1, accentFill);
    canvas.drawCircle(const Offset(19.2, 12.0), 2.1, accentStroke);
  }

  @override
  bool shouldRepaint(covariant _TournamentBracketPainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.accentColor != accentColor;
}
