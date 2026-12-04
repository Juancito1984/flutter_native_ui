import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial bi-tonal de escudo heráldico de club de fútbol con estrella de título.
class ClubCrestIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final Color? secondaryColor;
  final String? semanticLabel;

  const ClubCrestIcon({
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
        (palette!.isDark ? palette.onSurface : const Color(0xFF1565C0));
    final accent = secondaryColor ??
        (palette!.isDark ? palette.primary : const Color(0xFFFFB300));

    return wrapWithSemantics(
      semanticLabel: semanticLabel,
      child: SizedBox(
        width: size,
        height: size,
        child: CustomPaint(
          size: Size(size, size),
          painter: _ClubCrestPainter(
            primaryColor: primary,
            accentColor: accent,
          ),
        ),
      ),
    );
  }
}

class _ClubCrestPainter extends CustomPainter {
  static final Path _crestPath = Path()
    ..moveTo(12.0, 3.2)
    ..lineTo(19.2, 5.6)
    ..lineTo(19.2, 12.2)
    ..cubicTo(19.2, 16.5, 15.9, 19.6, 12.0, 21.0)
    ..cubicTo(8.1, 19.6, 4.8, 16.5, 4.8, 12.2)
    ..lineTo(4.8, 5.6)
    ..close();

  static final Path _sashPath = Path()
    ..moveTo(5.6, 14.4)
    ..lineTo(16.6, 5.0);

  static final Path _starPath = _buildStarPath();

  static Path _buildStarPath() {
    const cx = 12.0;
    const cy = 12.2;
    const outerR = 2.6;
    const innerR = 1.15;
    final path = Path();
    for (int i = 0; i < 10; i++) {
      final r = i.isEven ? outerR : innerR;
      final angle = (i * math.pi / 5) - math.pi / 2;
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

  const _ClubCrestPainter({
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
      ..strokeWidth = 1.65
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    final accentFill = Paint()
      ..color = accentColor
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final accentStroke = Paint()
      ..color = accentColor.withValues(alpha: 0.5)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.3
      ..strokeCap = StrokeCap.round
      ..isAntiAlias = true;

    // Escudo del club y franja diagonal interna
    canvas.drawPath(_crestPath, primaryFill);
    canvas.drawPath(_sashPath, accentStroke);
    canvas.drawPath(_crestPath, primaryStroke);

    // Estrella central de campeonato
    canvas.drawPath(_starPath, accentFill);
  }

  @override
  bool shouldRepaint(covariant _ClubCrestPainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.accentColor != accentColor;
}
