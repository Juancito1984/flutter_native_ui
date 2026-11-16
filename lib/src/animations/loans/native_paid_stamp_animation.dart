import 'dart:math' as math;
import 'package:flutter/material.dart';

/// Animación nativa de sello de "PAGADO" / "CANCELADO" con impacto y rotación para préstamos liquidados.
class NativePaidStampAnimation extends StatefulWidget {
  final double size;
  final Color stampColor;
  final Duration duration;

  const NativePaidStampAnimation({
    super.key,
    this.size = 64.0,
    this.stampColor = const Color(0xFF2E7D32),
    this.duration = const Duration(milliseconds: 2200),
  });

  @override
  State<NativePaidStampAnimation> createState() => _NativePaidStampAnimationState();
}

class _NativePaidStampAnimationState extends State<NativePaidStampAnimation>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return SizedBox(
            width: widget.size,
            height: widget.size,
            child: CustomPaint(
              painter: _PaidStampPainter(
                progress: _controller.value,
                stampColor: widget.stampColor,
              ),
            ),
          );
        },
      ),
    );
  }
}

class _PaidStampPainter extends CustomPainter {
  final double progress;
  final Color stampColor;

  const _PaidStampPainter({
    required this.progress,
    required this.stampColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 64.0;
    canvas.scale(scale, scale);

    // Animación de impacto: de 0.0 a 0.3 aparece cayendo con escala
    // De 0.3 a 0.85 se queda estampado fijo con brillo
    // De 0.85 a 1.0 se desvanece suavemente para el loop
    double stampScale = 1.0;
    double alpha = 1.0;

    if (progress < 0.25) {
      final t = progress / 0.25;
      stampScale = 1.6 - (0.6 * t); // efecto de impacto hacia abajo
      alpha = t.clamp(0.0, 1.0);
    } else if (progress > 0.85) {
      alpha = ((1.0 - progress) / 0.15).clamp(0.0, 1.0);
    }

    final center = const Offset(32.0, 32.0);

    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.rotate(-15.0 * math.pi / 180.0); // ángulo clásico de sello inclinado
    canvas.scale(stampScale, stampScale);

    final borderPaint = Paint()
      ..color = stampColor.withValues(alpha: alpha)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.0
      ..strokeCap = StrokeCap.round
      ..isAntiAlias = true;

    final fillPaint = Paint()
      ..color = stampColor.withValues(alpha: alpha * 0.12)
      ..style = PaintingStyle.fill;

    // Caja rectangular con esquinas redondeadas del sello
    final stampRRect = RRect.fromRectAndRadius(
      Rect.fromCenter(center: Offset.zero, width: 50.0, height: 26.0),
      const Radius.circular(4.0),
    );
    canvas.drawRRect(stampRRect, fillPaint);
    canvas.drawRRect(stampRRect, borderPaint);

    // Doble borde interno fino
    final innerRRect = RRect.fromRectAndRadius(
      Rect.fromCenter(center: Offset.zero, width: 44.0, height: 20.0),
      const Radius.circular(2.5),
    );
    canvas.drawRRect(innerRRect, borderPaint..strokeWidth = 1.2);

    // Letras "PAID" dibujadas vectorialmente
    final letterPaint = Paint()
      ..color = stampColor.withValues(alpha: alpha)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0
      ..strokeCap = StrokeCap.square;

    // P
    canvas.drawLine(const Offset(-16, -5), const Offset(-16, 5), letterPaint);
    final pArc = Path()
      ..moveTo(-16, -5)
      ..lineTo(-12, -5)
      ..arcToPoint(const Offset(-12, 0), radius: const Radius.circular(2.5))
      ..lineTo(-16, 0);
    canvas.drawPath(pArc, letterPaint);

    // A
    final aPath = Path()
      ..moveTo(-8, 5)
      ..lineTo(-5, -5)
      ..lineTo(-2, 5);
    canvas.drawPath(aPath, letterPaint);
    canvas.drawLine(const Offset(-7, 1), const Offset(-3, 1), letterPaint);

    // I
    canvas.drawLine(const Offset(3, -5), const Offset(3, 5), letterPaint);

    // D
    canvas.drawLine(const Offset(8, -5), const Offset(8, 5), letterPaint);
    final dArc = Path()
      ..moveTo(8, -5)
      ..lineTo(11, -5)
      ..arcToPoint(const Offset(11, 5), radius: const Radius.circular(4.5))
      ..lineTo(8, 5);
    canvas.drawPath(dArc, letterPaint);

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _PaidStampPainter oldDelegate) =>
      oldDelegate.progress != progress || oldDelegate.stampColor != stampColor;
}
