import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial bi-tonal de Foco Domótico Inteligente.
class LightBulbSmartIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final Color? secondaryColor;
  final String? semanticLabel;

  const LightBulbSmartIcon({
    super.key,
    this.size = 24.0,
    this.color,
    this.secondaryColor,
    this.semanticLabel,
  });

  @override
  Widget build(BuildContext context) {
    final palette = color == null ? NativeUiTheme.resolve(context) : null;

    final primary =
        color ?? (palette!.isDark ? palette.onSurface : palette.primary);
    final goldAccent = secondaryColor ?? const Color(0xFFFFCA28);

    return wrapWithSemantics(
      semanticLabel: semanticLabel,
      child: SizedBox(
        width: size,
        height: size,
        child: CustomPaint(
          size: Size(size, size),
          painter: _LightBulbSmartIconPainter(
            primaryColor: primary,
            accentColor: goldAccent,
          ),
        ),
      ),
    );
  }
}

class _LightBulbSmartIconPainter extends CustomPainter {
  final Color primaryColor;
  final Color accentColor;

  const _LightBulbSmartIconPainter({
    required this.primaryColor,
    required this.accentColor,
  });

  // Perfectly symmetric bulb contour about x = 12.0.
  static final Path _bulbPath = Path()
    ..moveTo(9.0, 17.8)
    ..lineTo(15.0, 17.8)
    ..lineTo(15.0, 15.8)
    ..cubicTo(17.8, 13.8, 18.8, 10.2, 17.2, 6.6)
    ..cubicTo(15.6, 3.0, 8.4, 3.0, 6.8, 6.6)
    ..cubicTo(5.2, 10.2, 6.2, 13.8, 9.0, 15.8)
    ..close();

  // Symmetric Wi-Fi signal waves centered at (12.0, 13.4).
  static final Path _wifiArcsPath = Path()
    ..addArc(
      Rect.fromCircle(center: const Offset(12.0, 13.4), radius: 4.1),
      -3 * math.pi / 4,
      math.pi / 2,
    )
    ..addArc(
      Rect.fromCircle(center: const Offset(12.0, 13.4), radius: 1.95),
      -3 * math.pi / 4,
      math.pi / 2,
    );

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final mainStroke = Paint()
      ..color = primaryColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.8
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    final accentStroke = Paint()
      ..color = accentColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.45
      ..strokeCap = StrokeCap.round
      ..isAntiAlias = true;

    final accentFill = Paint()
      ..color = accentColor
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    // Symmetric Bulb Contour
    canvas.drawPath(_bulbPath, mainStroke);

    // Symmetric Base Screw Line
    canvas.drawLine(
      const Offset(9.8, 20.4),
      const Offset(14.2, 20.4),
      mainStroke,
    );

    // Centered Smart Wi-Fi Waves & Node Inside Bulb
    canvas.drawPath(_wifiArcsPath, accentStroke);
    canvas.drawCircle(const Offset(12.0, 13.5), 0.78, accentFill);
  }

  @override
  bool shouldRepaint(covariant _LightBulbSmartIconPainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.accentColor != accentColor;
}
