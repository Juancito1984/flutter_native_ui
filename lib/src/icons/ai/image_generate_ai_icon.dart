import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial bi-tonal de Generación de Imágenes con IA.
class ImageGenerateAiIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final Color? secondaryColor;
  final String? semanticLabel;

  const ImageGenerateAiIcon({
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
          painter: _ImageGenerateAiPainter(
            primaryColor: primary,
            accentColor: accent,
          ),
        ),
      ),
    );
  }
}

class _ImageGenerateAiPainter extends CustomPainter {
  final Color primaryColor;
  final Color accentColor;

  const _ImageGenerateAiPainter({
    required this.primaryColor,
    required this.accentColor,
  });

  static final RRect _frame = RRect.fromRectAndRadius(
    const Rect.fromLTWH(2.8, 4.5, 16.4, 15.5),
    const Radius.circular(2.8),
  );

  static final Path _mountains = Path()
    ..moveTo(4.3, 17.4)
    ..lineTo(8.5, 12.5)
    ..lineTo(11.6, 15.6)
    ..lineTo(14.1, 13.3)
    ..lineTo(17.7, 17.4);

  static final Path _sparkle = Path()
    ..moveTo(19.2, 2.2)
    ..cubicTo(19.2, 4.0, 20.4, 5.2, 22.2, 5.2)
    ..cubicTo(20.4, 5.2, 19.2, 6.4, 19.2, 8.2)
    ..cubicTo(19.2, 6.4, 18.0, 5.2, 16.2, 5.2)
    ..cubicTo(18.0, 5.2, 19.2, 4.0, 19.2, 2.2)
    ..close();

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final mainStroke = Paint()
      ..color = primaryColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.65
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    canvas.drawRRect(_frame, mainStroke);
    canvas.drawPath(_mountains, mainStroke);

    final accentFill = Paint()
      ..color = accentColor
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;
    canvas.drawCircle(const Offset(7.4, 9.2), 1.4, accentFill);
    canvas.drawPath(_sparkle, accentFill);
  }

  @override
  bool shouldRepaint(covariant _ImageGenerateAiPainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.accentColor != accentColor;
}
