import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial bi-tonal de Cerebro / IA / Redes Neuronales.
class BrainAiIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final Color? secondaryColor;
  final String? semanticLabel;

  const BrainAiIcon({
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
          painter: _BrainAiIconPainter(
            primaryColor: primary,
            accentColor: accent,
          ),
        ),
      ),
    );
  }
}

class _BrainAiIconPainter extends CustomPainter {
  final Color primaryColor;
  final Color accentColor;

  const _BrainAiIconPainter({
    required this.primaryColor,
    required this.accentColor,
  });

  static final Path _leftHemisphere = Path()
    ..moveTo(12.0, 5.2)
    ..cubicTo(11.6, 3.3, 9.0, 2.7, 7.5, 4.1)
    ..cubicTo(5.5, 4.3, 4.3, 6.0, 4.7, 7.9)
    ..cubicTo(2.9, 8.9, 2.6, 11.4, 4.1, 12.8)
    ..cubicTo(3.0, 14.5, 3.9, 17.2, 6.1, 17.6)
    ..cubicTo(6.7, 19.8, 9.4, 20.6, 11.2, 19.3)
    ..cubicTo(11.7, 18.9, 12.0, 18.4, 12.0, 17.8)
    ..lineTo(12.0, 5.2);

  static final Path _rightHemisphere = Path()
    ..moveTo(12.0, 5.2)
    ..cubicTo(12.4, 3.3, 15.0, 2.7, 16.5, 4.1)
    ..cubicTo(18.5, 4.3, 19.7, 6.0, 19.3, 7.9)
    ..cubicTo(21.1, 8.9, 21.4, 11.4, 19.9, 12.8)
    ..cubicTo(21.0, 14.5, 20.1, 17.2, 17.9, 17.6)
    ..cubicTo(17.3, 19.8, 14.6, 20.6, 12.8, 19.3)
    ..cubicTo(12.3, 18.9, 12.0, 18.4, 12.0, 17.8);

  static final Path _leftFolds = Path()
    ..moveTo(7.4, 7.6)
    ..cubicTo(9.1, 7.5, 9.7, 9.1, 8.4, 10.2)
    ..moveTo(6.6, 13.9)
    ..cubicTo(8.3, 13.3, 9.6, 14.5, 9.2, 16.1);

  static final Path _circuitTraces = Path()
    ..moveTo(12.0, 8.2)
    ..lineTo(14.5, 8.2)
    ..lineTo(16.0, 6.7)
    ..moveTo(12.0, 12.0)
    ..lineTo(16.6, 12.0)
    ..moveTo(12.0, 15.6)
    ..lineTo(14.5, 15.6)
    ..lineTo(16.0, 17.1);

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final mainPaint = Paint()
      ..color = primaryColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.65
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    final foldPaint = Paint()
      ..color = primaryColor.withValues(alpha: 0.8)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.35
      ..strokeCap = StrokeCap.round
      ..isAntiAlias = true;

    final accentStroke = Paint()
      ..color = accentColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.35
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    final accentFill = Paint()
      ..color = accentColor
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    canvas.drawPath(_leftHemisphere, mainPaint);
    canvas.drawPath(_rightHemisphere, mainPaint);
    canvas.drawPath(_leftFolds, foldPaint);

    canvas.drawPath(_circuitTraces, accentStroke);
    canvas.drawCircle(const Offset(16.5, 6.3), 1.15, accentFill);
    canvas.drawCircle(const Offset(17.3, 12.0), 1.15, accentFill);
    canvas.drawCircle(const Offset(16.5, 17.5), 1.15, accentFill);
  }

  @override
  bool shouldRepaint(covariant _BrainAiIconPainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.accentColor != accentColor;
}
