import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial bi-tonal de cancha de fútbol con áreas penales y círculo central.
class SoccerFieldIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final Color? secondaryColor;
  final String? semanticLabel;

  const SoccerFieldIcon({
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
        (palette!.isDark ? palette.onSurface : const Color(0xFF2E7D32));
    final accent = secondaryColor ??
        (palette!.isDark ? palette.primary : const Color(0xFFFFB300));

    return wrapWithSemantics(
      semanticLabel: semanticLabel,
      child: SizedBox(
        width: size,
        height: size,
        child: CustomPaint(
          size: Size(size, size),
          painter: _SoccerFieldPainter(
            primaryColor: primary,
            accentColor: accent,
          ),
        ),
      ),
    );
  }
}

class _SoccerFieldPainter extends CustomPainter {
  static final RRect _fieldRRect = RRect.fromRectAndRadius(
    const Rect.fromLTWH(2.6, 5.2, 18.8, 13.6),
    const Radius.circular(1.6),
  );

  static final Path _leftPenaltyPath = Path()
    ..moveTo(2.6, 8.6)
    ..lineTo(6.2, 8.6)
    ..lineTo(6.2, 15.4)
    ..lineTo(2.6, 15.4);

  static final Path _rightPenaltyPath = Path()
    ..moveTo(21.4, 8.6)
    ..lineTo(17.8, 8.6)
    ..lineTo(17.8, 15.4)
    ..lineTo(21.4, 15.4);

  final Color primaryColor;
  final Color accentColor;

  const _SoccerFieldPainter({
    required this.primaryColor,
    required this.accentColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final fieldFill = Paint()
      ..color = primaryColor.withValues(alpha: 0.14)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final primaryStroke = Paint()
      ..color = primaryColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.55
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    final accentStroke = Paint()
      ..color = accentColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.45
      ..isAntiAlias = true;

    final accentFill = Paint()
      ..color = accentColor
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    // Perímetro del campo y línea media
    canvas.drawRRect(_fieldRRect, fieldFill);
    canvas.drawRRect(_fieldRRect, primaryStroke);
    canvas.drawLine(
      const Offset(12.0, 5.2),
      const Offset(12.0, 18.8),
      primaryStroke..strokeWidth = 1.35,
    );

    // Áreas penales izquierda y derecha
    canvas.drawPath(_leftPenaltyPath, primaryStroke);
    canvas.drawPath(_rightPenaltyPath, primaryStroke);

    // Círculo y punto central en color de acento
    canvas.drawCircle(const Offset(12.0, 12.0), 2.8, accentStroke);
    canvas.drawCircle(const Offset(12.0, 12.0), 0.9, accentFill);
  }

  @override
  bool shouldRepaint(covariant _SoccerFieldPainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.accentColor != accentColor;
}
