import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial bi-tonal de portería de fútbol con red y balón en anotación.
class GoalNetIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final Color? secondaryColor;
  final String? semanticLabel;

  const GoalNetIcon({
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
          painter: _GoalNetPainter(
            primaryColor: primary,
            accentColor: accent,
          ),
        ),
      ),
    );
  }
}

class _GoalNetPainter extends CustomPainter {
  // Postes y travesaño principales
  static final Path _framePath = Path()
    ..moveTo(3.4, 19.6)
    ..lineTo(3.4, 6.4)
    ..lineTo(20.6, 6.4)
    ..lineTo(20.6, 19.6);

  // Profundidad de la red
  static final Path _netDepthPath = Path()
    ..moveTo(3.4, 6.4)
    ..lineTo(6.0, 9.6)
    ..lineTo(18.0, 9.6)
    ..lineTo(20.6, 6.4)
    ..moveTo(6.0, 9.6)
    ..lineTo(6.0, 19.2)
    ..moveTo(18.0, 9.6)
    ..lineTo(18.0, 19.2);

  // Trama de red interna
  static final Path _meshPath = Path()
    ..moveTo(9.0, 9.6)
    ..lineTo(9.0, 19.2)
    ..moveTo(12.0, 9.6)
    ..lineTo(12.0, 19.2)
    ..moveTo(15.0, 9.6)
    ..lineTo(15.0, 19.2)
    ..moveTo(6.0, 13.0)
    ..lineTo(18.0, 13.0)
    ..moveTo(6.0, 16.2)
    ..lineTo(18.0, 16.2);

  final Color primaryColor;
  final Color accentColor;

  const _GoalNetPainter({
    required this.primaryColor,
    required this.accentColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final framePaint = Paint()
      ..color = primaryColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.8
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    final meshPaint = Paint()
      ..color = primaryColor.withValues(alpha: 0.55)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.05
      ..strokeCap = StrokeCap.round
      ..isAntiAlias = true;

    final accentFill = Paint()
      ..color = accentColor.withValues(alpha: 0.24)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final accentStroke = Paint()
      ..color = accentColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5
      ..isAntiAlias = true;

    // Red y estructura del arco
    canvas.drawPath(_meshPath, meshPaint);
    canvas.drawPath(_netDepthPath, meshPaint..strokeWidth = 1.25);
    canvas.drawPath(_framePath, framePaint);

    // Línea de gol
    canvas.drawLine(
      const Offset(2.4, 19.6),
      const Offset(21.6, 19.6),
      framePaint..strokeWidth = 1.3,
    );

    // Balón entrando al ángulo izquierdo del arco
    const ballCenter = Offset(9.4, 13.8);
    canvas.drawCircle(ballCenter, 2.6, accentFill);
    canvas.drawCircle(ballCenter, 2.6, accentStroke);
    canvas.drawCircle(
      ballCenter,
      0.85,
      Paint()
        ..color = accentColor
        ..style = PaintingStyle.fill,
    );
  }

  @override
  bool shouldRepaint(covariant _GoalNetPainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.accentColor != accentColor;
}
