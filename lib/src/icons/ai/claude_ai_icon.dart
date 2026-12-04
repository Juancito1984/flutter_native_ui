import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import '../../utils/native_ui_helpers.dart';

/// Icono vectorial oficial de Claude AI (Anthropic, estallido solar terracota `#D97757` o color personalizado).
class ClaudeAiIcon extends StatelessWidget {
  final double size;
  final Color? color;
  final String? semanticLabel;

  const ClaudeAiIcon({
    super.key,
    this.size = 24.0,
    this.color,
    this.semanticLabel,
  });

  @override
  Widget build(BuildContext context) {
    final activeColor = color ?? const Color(0xFFD97757);

    return wrapWithSemantics(
      semanticLabel: semanticLabel,
      child: SizedBox(
        width: size,
        height: size,
        child: CustomPaint(
          size: Size(size, size),
          painter: _ClaudeAiPainter(color: activeColor),
        ),
      ),
    );
  }
}

class _ClaudeAiPainter extends CustomPainter {
  final Color color;

  const _ClaudeAiPainter({required this.color});

  static const List<double> _rayLengths = [
    9.2,
    6.4,
    8.7,
    6.1,
    9.0,
    6.6,
    8.8,
    6.2,
    9.1,
    6.5,
    8.6,
    6.3,
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final rayPaint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.65
      ..strokeCap = StrokeCap.round
      ..isAntiAlias = true;

    canvas.drawCircle(
      const Offset(12.0, 12.0),
      2.3,
      Paint()
        ..color = color
        ..isAntiAlias = true,
    );

    for (int i = 0; i < _rayLengths.length; i++) {
      final angle = (i * 2 * math.pi / _rayLengths.length) - math.pi / 2;
      final len = _rayLengths[i];
      canvas.drawLine(
        Offset(12.0 + math.cos(angle) * 2.0, 12.0 + math.sin(angle) * 2.0),
        Offset(12.0 + math.cos(angle) * len, 12.0 + math.sin(angle) * len),
        rayPaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _ClaudeAiPainter oldDelegate) =>
      oldDelegate.color != color;
}
