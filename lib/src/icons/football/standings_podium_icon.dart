import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial bi-tonal de podio / tabla de posiciones (1°, 2° y 3° lugar).
class StandingsPodiumIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final Color? secondaryColor;
  final String? semanticLabel;

  const StandingsPodiumIcon({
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
          painter: _StandingsPodiumPainter(
            primaryColor: primary,
            accentColor: accent,
          ),
        ),
      ),
    );
  }
}

class _StandingsPodiumPainter extends CustomPainter {
  static final RRect _secondRRect = RRect.fromRectAndCorners(
    const Rect.fromLTWH(3.4, 13.0, 5.4, 7.2),
    topLeft: const Radius.circular(1.2),
    topRight: const Radius.circular(1.2),
  );

  static final RRect _firstRRect = RRect.fromRectAndCorners(
    const Rect.fromLTWH(9.3, 9.6, 5.4, 10.6),
    topLeft: const Radius.circular(1.2),
    topRight: const Radius.circular(1.2),
  );

  static final RRect _thirdRRect = RRect.fromRectAndCorners(
    const Rect.fromLTWH(15.2, 15.2, 5.4, 5.0),
    topLeft: const Radius.circular(1.2),
    topRight: const Radius.circular(1.2),
  );

  static final Path _starPath = _buildStarPath();

  static Path _buildStarPath() {
    const cx = 12.0;
    const cy = 5.4;
    const outerR = 2.4;
    const innerR = 1.1;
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

  const _StandingsPodiumPainter({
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
      ..strokeWidth = 1.55
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    final accentFill = Paint()
      ..color = accentColor.withValues(alpha: 0.22)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final accentStroke = Paint()
      ..color = accentColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.55
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    // Estrella del primer lugar
    canvas.drawPath(_starPath, accentFill..color = accentColor);

    // Columnas del podio (2°, 1° destacado, 3°)
    canvas.drawRRect(_secondRRect, primaryStroke);
    canvas.drawRRect(
      _firstRRect,
      Paint()
        ..color = accentColor.withValues(alpha: 0.18)
        ..style = PaintingStyle.fill,
    );
    canvas.drawRRect(_firstRRect, accentStroke);
    canvas.drawRRect(_thirdRRect, primaryStroke);

    // Base del podio
    canvas.drawLine(
      const Offset(2.6, 20.2),
      const Offset(21.4, 20.2),
      primaryStroke..strokeWidth = 1.6,
    );
  }

  @override
  bool shouldRepaint(covariant _StandingsPodiumPainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.accentColor != accentColor;
}
