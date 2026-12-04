import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial bi-tonal de Soporte y Atención al Cliente (Diadema).
class SupportHeadsetIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final Color? secondaryColor;
  final String? semanticLabel;

  const SupportHeadsetIcon({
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

    final primary =
        color ?? (palette!.isDark ? palette.onSurface : palette.primary);
    final accent = secondaryColor ??
        (palette!.isDark ? palette.primary : palette.secondary);

    return wrapWithSemantics(
      semanticLabel: semanticLabel,
      child: SizedBox(
        width: size,
        height: size,
        child: CustomPaint(
          size: Size(size, size),
          painter: _SupportHeadsetPainter(
            primaryColor: primary,
            accentColor: accent,
          ),
        ),
      ),
    );
  }
}

class _SupportHeadsetPainter extends CustomPainter {
  final Color primaryColor;
  final Color accentColor;

  const _SupportHeadsetPainter({
    required this.primaryColor,
    required this.accentColor,
  });

  static final RRect _leftCup = RRect.fromRectAndRadius(
    const Rect.fromLTWH(3.2, 10.8, 3.6, 6.2),
    const Radius.circular(1.6),
  );
  static final RRect _rightCup = RRect.fromRectAndRadius(
    const Rect.fromLTWH(17.2, 10.8, 3.6, 6.2),
    const Radius.circular(1.6),
  );

  static final Path _micBoom = Path()
    ..moveTo(19.0, 17.0)
    ..cubicTo(19.0, 19.6, 16.5, 20.4, 13.0, 20.4);

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final mainStroke = Paint()
      ..color = primaryColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.7
      ..strokeCap = StrokeCap.round
      ..isAntiAlias = true;

    canvas.drawArc(
      const Rect.fromLTWH(4.5, 4.0, 15.0, 15.0),
      math.pi,
      math.pi,
      false,
      mainStroke,
    );

    canvas.drawRRect(_leftCup, mainStroke);
    canvas.drawRRect(_rightCup, mainStroke);

    final accentStroke = Paint()
      ..color = accentColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.65
      ..strokeCap = StrokeCap.round
      ..isAntiAlias = true;
    canvas.drawPath(_micBoom, accentStroke);
    canvas.drawCircle(
      const Offset(12.2, 20.4),
      1.3,
      Paint()
        ..color = accentColor
        ..isAntiAlias = true,
    );
  }

  @override
  bool shouldRepaint(covariant _SupportHeadsetPainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.accentColor != accentColor;
}
