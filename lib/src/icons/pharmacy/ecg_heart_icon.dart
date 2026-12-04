import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial bi-tonal de Electrocardiograma / Corazón ECG.
class EcgHeartIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final Color? secondaryColor;
  final String? semanticLabel;

  const EcgHeartIcon({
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
        color ?? (palette!.isDark ? palette.onSurface : const Color(0xFFE53935));
    final accent = secondaryColor ??
        (palette!.isDark ? palette.primary : palette.secondary);

    return wrapWithSemantics(
      semanticLabel: semanticLabel,
      child: SizedBox(
        width: size,
        height: size,
        child: CustomPaint(
          size: Size(size, size),
          painter: _EcgHeartPainter(
            primaryColor: primary,
            accentColor: accent,
          ),
        ),
      ),
    );
  }
}

class _EcgHeartPainter extends CustomPainter {
  final Color primaryColor;
  final Color accentColor;

  const _EcgHeartPainter({
    required this.primaryColor,
    required this.accentColor,
  });

  static final Path _heartPath = Path()
    ..moveTo(12.0, 20.3)
    ..cubicTo(6.5, 16.4, 3.0, 12.6, 3.0, 8.6)
    ..cubicTo(3.0, 5.7, 5.2, 3.8, 7.8, 3.8)
    ..cubicTo(9.6, 3.8, 11.1, 4.8, 12.0, 6.2)
    ..cubicTo(12.9, 4.8, 14.4, 3.8, 16.2, 3.8)
    ..cubicTo(18.8, 3.8, 21.0, 5.7, 21.0, 8.6)
    ..cubicTo(21.0, 12.6, 17.5, 16.4, 12.0, 20.3)
    ..close();

  static final Path _ecgWave = Path()
    ..moveTo(5.6, 11.8)
    ..lineTo(8.3, 11.8)
    ..lineTo(9.8, 8.3)
    ..lineTo(12.2, 14.9)
    ..lineTo(14.1, 10.2)
    ..lineTo(15.4, 11.8)
    ..lineTo(18.4, 11.8);

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    canvas.drawPath(
      _heartPath,
      Paint()
        ..color = primaryColor.withValues(alpha: 0.14)
        ..style = PaintingStyle.fill
        ..isAntiAlias = true,
    );

    canvas.drawPath(
      _heartPath,
      Paint()
        ..color = primaryColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.65
        ..strokeJoin = StrokeJoin.round
        ..isAntiAlias = true,
    );

    canvas.drawPath(
      _ecgWave,
      Paint()
        ..color = accentColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.65
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..isAntiAlias = true,
    );
  }

  @override
  bool shouldRepaint(covariant _EcgHeartPainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.accentColor != accentColor;
}
