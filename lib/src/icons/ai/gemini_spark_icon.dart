import 'package:flutter/widgets.dart';

import '../../utils/native_ui_helpers.dart';

/// Icono vectorial oficial de Gemini Spark (estrella cóncava de 4 puntas con degradado azul-violeta o colores personalizados).
class GeminiSparkIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final Color? secondaryColor;
  final String? semanticLabel;

  const GeminiSparkIcon({
    super.key,
    this.size = 24.0,
    this.color,
    this.secondaryColor,
    this.semanticLabel,
  });

  @override
  Widget build(BuildContext context) {
    final startColor = color ?? const Color(0xFF4285F4);
    final endColor = secondaryColor ??
        (color != null ? color!.withValues(alpha: 0.72) : const Color(0xFF9B72CB));

    return wrapWithSemantics(
      semanticLabel: semanticLabel,
      child: SizedBox(
        width: size,
        height: size,
        child: CustomPaint(
          size: Size(size, size),
          painter: _GeminiSparkPainter(
            startColor: startColor,
            endColor: endColor,
          ),
        ),
      ),
    );
  }
}

class _GeminiSparkPainter extends CustomPainter {
  final Color startColor;
  final Color endColor;

  const _GeminiSparkPainter({
    required this.startColor,
    required this.endColor,
  });

  static final Path _sparkPath = Path()
    ..moveTo(12.0, 2.0)
    ..cubicTo(12.0, 7.6, 16.4, 12.0, 22.0, 12.0)
    ..cubicTo(16.4, 12.0, 12.0, 16.4, 12.0, 22.0)
    ..cubicTo(12.0, 16.4, 7.6, 12.0, 2.0, 12.0)
    ..cubicTo(7.6, 12.0, 12.0, 7.6, 12.0, 2.0)
    ..close();

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final shader = LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [startColor, endColor],
    ).createShader(const Rect.fromLTWH(2.0, 2.0, 20.0, 20.0));

    canvas.drawPath(
      _sparkPath,
      Paint()
        ..shader = shader
        ..style = PaintingStyle.fill
        ..isAntiAlias = true,
    );
  }

  @override
  bool shouldRepaint(covariant _GeminiSparkPainter oldDelegate) =>
      oldDelegate.startColor != startColor || oldDelegate.endColor != endColor;
}
