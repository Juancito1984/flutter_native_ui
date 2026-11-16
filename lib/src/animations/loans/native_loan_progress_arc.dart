import 'dart:math' as math;
import 'package:flutter/material.dart';

/// Animación nativa de indicador de amortización y progreso de pago de préstamos (60-120 FPS).
class NativeLoanProgressArc extends StatefulWidget {
  final double size;
  final double percent; // 0.0 a 1.0 (si es null o animación automática, oscila)
  final Color trackColor;
  final Color progressColor;
  final Duration duration;

  const NativeLoanProgressArc({
    super.key,
    this.size = 64.0,
    this.percent = 0.75,
    this.trackColor = const Color(0xFFE0E0E0),
    this.progressColor = const Color(0xFF1E88E5),
    this.duration = const Duration(milliseconds: 2000),
  });

  @override
  State<NativeLoanProgressArc> createState() => _NativeLoanProgressArcState();
}

class _NativeLoanProgressArcState extends State<NativeLoanProgressArc>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
    )..repeat(reverse: true);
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
              painter: _LoanProgressArcPainter(
                progress: _controller.value,
                trackColor: widget.trackColor,
                progressColor: widget.progressColor,
              ),
            ),
          );
        },
      ),
    );
  }
}

class _LoanProgressArcPainter extends CustomPainter {
  final double progress;
  final Color trackColor;
  final Color progressColor;

  const _LoanProgressArcPainter({
    required this.progress,
    required this.trackColor,
    required this.progressColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2.0, size.height / 2.0);
    final radius = (size.width - 12.0) / 2.0;

    // Arco de fondo (Track) 270 grados
    const startAngle = 0.75 * math.pi;
    const sweepTotal = 1.5 * math.pi;

    final trackPaint = Paint()
      ..color = trackColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 5.0
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      sweepTotal,
      false,
      trackPaint,
    );

    // Arco activo animado
    final currentSweep = sweepTotal * (0.2 + progress * 0.75);
    final activePaint = Paint()
      ..color = progressColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 6.0
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      currentSweep,
      false,
      activePaint,
    );

    // Indicador o punto terminal con brillo
    final endAngle = startAngle + currentSweep;
    final endX = center.dx + radius * math.cos(endAngle);
    final endY = center.dy + radius * math.sin(endAngle);

    canvas.drawCircle(Offset(endX, endY), 4.5, Paint()..color = const Color(0xFF00C853));
    canvas.drawCircle(Offset(endX, endY), 2.2, Paint()..color = Colors.white);

    // Símbolo de porcentaje o moneda en el centro
    final symbolPaint = Paint()
      ..color = progressColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0
      ..strokeCap = StrokeCap.round;

    canvas.drawLine(
      Offset(center.dx - 5.0, center.dy + 5.0),
      Offset(center.dx + 5.0, center.dy - 5.0),
      symbolPaint,
    );
    canvas.drawCircle(Offset(center.dx - 4.5, center.dy - 4.5), 1.5, Paint()..color = progressColor);
    canvas.drawCircle(Offset(center.dx + 4.5, center.dy + 4.5), 1.5, Paint()..color = progressColor);
  }

  @override
  bool shouldRepaint(covariant _LoanProgressArcPainter oldDelegate) =>
      oldDelegate.progress != progress ||
      oldDelegate.trackColor != trackColor ||
      oldDelegate.progressColor != progressColor;
}
