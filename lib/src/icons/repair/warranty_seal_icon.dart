import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial bi-tonal de sello de garantía y certificación técnica.
class WarrantySealIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final Color? secondaryColor;
  final String? semanticLabel;

  const WarrantySealIcon({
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
          painter: _WarrantySealPainter(
            primaryColor: primary,
            accentColor: accent,
          ),
        ),
      ),
    );
  }
}

class _WarrantySealPainter extends CustomPainter {
  static final Path _rosettePath = _buildRosettePath();

  static final Path _leftRibbonPath = Path()
    ..moveTo(8.4, 15.8)
    ..lineTo(6.8, 21.0)
    ..lineTo(9.8, 19.6)
    ..lineTo(11.4, 21.0)
    ..lineTo(11.6, 17.2);

  static final Path _rightRibbonPath = Path()
    ..moveTo(15.6, 15.8)
    ..lineTo(17.2, 21.0)
    ..lineTo(14.2, 19.6)
    ..lineTo(12.6, 21.0)
    ..lineTo(12.4, 17.2);

  static final Path _checkPath = Path()
    ..moveTo(9.4, 10.2)
    ..lineTo(11.3, 12.1)
    ..lineTo(14.8, 8.4);

  static Path _buildRosettePath() {
    const cx = 12.0;
    const cy = 10.2;
    const outerR = 7.0;
    const innerR = 5.7;
    const points = 12;
    final path = Path();
    for (int i = 0; i < points * 2; i++) {
      final r = i.isEven ? outerR : innerR;
      final angle = (i * math.pi / points) - math.pi / 2;
      final x = cx + r * math.cos(angle);
      final y = cy + r * math.sin(angle);
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }
    path.close();
    return path;
  }

  final Color primaryColor;
  final Color accentColor;

  const _WarrantySealPainter({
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
      ..strokeWidth = 1.5
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    final accentFill = Paint()
      ..color = accentColor.withValues(alpha: 0.16)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final accentStroke = Paint()
      ..color = accentColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.65
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    // Cintas inferiores del sello
    canvas.drawPath(_leftRibbonPath, primaryStroke);
    canvas.drawPath(_rightRibbonPath, primaryStroke);

    // Rosetón dentado de garantía
    canvas.drawPath(_rosettePath, accentFill);
    canvas.drawPath(_rosettePath, primaryStroke);

    // Check de garantía aprobada en el centro
    canvas.drawPath(_checkPath, accentStroke);
  }

  @override
  bool shouldRepaint(covariant _WarrantySealPainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.accentColor != accentColor;
}
