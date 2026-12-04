import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Icono vectorial oficial de OpenAI (flor hexagonal entrelazada adaptativa al tema).
class OpenAiIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final String? semanticLabel;

  const OpenAiIcon({
    super.key,
    this.size = 24.0,
    this.color,
    this.semanticLabel,
  });

  @override
  Widget build(BuildContext context) {
    final activeColor = color ?? NativeUiTheme.resolve(context).onSurface;

    return wrapWithSemantics(
      semanticLabel: semanticLabel,
      child: SizedBox(
        width: size,
        height: size,
        child: CustomPaint(
          size: Size(size, size),
          painter: _OpenAiPainter(color: activeColor),
        ),
      ),
    );
  }
}

class _OpenAiPainter extends CustomPainter {
  final Color color;

  const _OpenAiPainter({required this.color});

  static final Path _petalArc = Path()
    ..moveTo(-2.1, -3.6)
    ..lineTo(-2.1, -6.8)
    ..cubicTo(-2.1, -8.5, -0.4, -9.6, 1.3, -9.0)
    ..cubicTo(3.2, -8.3, 4.1, -6.4, 3.4, -4.4)
    ..lineTo(1.7, -1.5);

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final strokePaint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.45
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    canvas.save();
    canvas.translate(12.0, 12.0);
    for (int i = 0; i < 6; i++) {
      canvas.drawPath(_petalArc, strokePaint);
      canvas.rotate(math.pi / 3);
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _OpenAiPainter oldDelegate) =>
      oldDelegate.color != color;
}
