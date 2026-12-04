import 'dart:math' as math;
import 'package:flutter/widgets.dart';

import '../../utils/native_ui_helpers.dart';

/// Animación nativa de indicador de amortización y progreso de pago de préstamos (60-120 FPS).
class NativeLoanProgressArc extends StatefulWidget {
  final double size;
  final double percent; // 0.0 a 1.0 (valor en modo reducido)
  final Color trackColor;
  final Color progressColor;
  final Duration duration;
  final String? semanticLabel;
  final bool animate;
  final bool repeat;
  final VoidCallback? onCompleted;

  /// Progreso determinado opcional entre `0.0` y `1.0` de amortización.
  /// Cuando es `null`, el arco oscila de forma continua.
  final double? progress;

  const NativeLoanProgressArc({
    super.key,
    this.size = 64.0,
    this.percent = 0.75,
    this.trackColor = const Color(0xFFE0E0E0),
    this.progressColor = const Color(0xFF1E88E5),
    this.duration = const Duration(milliseconds: 2000),
    this.semanticLabel,
    this.animate = true,
    this.repeat = true,
    this.onCompleted,
    this.progress,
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
    );
    _controller.addStatusListener(_handleStatusChange);
  }

  NativeAnimationMode get _effectiveMode => widget.repeat
      ? NativeAnimationMode.repeatReverse
      : NativeAnimationMode.forward;

  void _handleStatusChange(AnimationStatus status) {
    if (status == AnimationStatus.completed) {
      widget.onCompleted?.call();
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    syncNativeAnimationController(
      controller: _controller,
      duration: widget.duration,
      disableAnimations: MediaQuery.disableAnimationsOf(context),
      mode: _effectiveMode,
      animate: widget.animate,
      targetValue: widget.progress,
      reducedMotionValue: widget.percent.clamp(0.0, 1.0),
    );
  }

  @override
  void didUpdateWidget(covariant NativeLoanProgressArc oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.duration != widget.duration ||
        oldWidget.percent != widget.percent ||
        oldWidget.animate != widget.animate ||
        oldWidget.repeat != widget.repeat ||
        oldWidget.progress != widget.progress) {
      syncNativeAnimationController(
        controller: _controller,
        duration: widget.duration,
        disableAnimations: MediaQuery.disableAnimationsOf(context),
        mode: _effectiveMode,
        animate: widget.animate,
        modeChanged: oldWidget.repeat != widget.repeat,
        targetValue: widget.progress,
        reducedMotionValue: widget.percent.clamp(0.0, 1.0),
      );
    }
  }

  @override
  void dispose() {
    _controller.removeStatusListener(_handleStatusChange);
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return wrapWithSemantics(
      semanticLabel: widget.semanticLabel,
      child: RepaintBoundary(
        child: CustomPaint(
          size: Size(widget.size, widget.size),
          willChange: true,
          painter: _LoanProgressArcPainter(
            animation: _controller,
            trackColor: widget.trackColor,
            progressColor: widget.progressColor,
            isDeterminate: widget.progress != null,
          ),
        ),
      ),
    );
  }
}

class _LoanProgressArcPainter extends CustomPainter {
  final Animation<double> animation;
  final Color trackColor;
  final Color progressColor;
  final bool isDeterminate;

  _LoanProgressArcPainter({
    required this.animation,
    required this.trackColor,
    required this.progressColor,
    required this.isDeterminate,
  }) : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    final progress = animation.value;
    final center = Offset(size.width / 2.0, size.height / 2.0);
    final radius = (size.width - 12.0) / 2.0;

    // Arco de fondo (Track) 270 grados
    const startAngle = 0.75 * math.pi;
    const sweepTotal = 1.5 * math.pi;
    final arcRect = Rect.fromCircle(center: center, radius: radius);

    final trackPaint = Paint()
      ..color = trackColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 5.0
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(arcRect, startAngle, sweepTotal, false, trackPaint);

    // Arco activo animado
    final currentSweep = isDeterminate
        ? sweepTotal * progress
        : sweepTotal * (0.2 + progress * 0.75);
    final activePaint = Paint()
      ..color = progressColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 6.0
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(arcRect, startAngle, currentSweep, false, activePaint);

    // Indicador o punto terminal con brillo
    final endAngle = startAngle + currentSweep;
    final endX = center.dx + radius * math.cos(endAngle);
    final endY = center.dy + radius * math.sin(endAngle);

    canvas.drawCircle(
      Offset(endX, endY),
      4.5,
      Paint()..color = const Color(0xFF00C853),
    );
    canvas.drawCircle(
      Offset(endX, endY),
      2.2,
      Paint()..color = const Color(0xFFFFFFFF),
    );

    // Símbolo de porcentaje o moneda en el centro
    final symbolPaint = Paint()
      ..color = progressColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0
      ..strokeCap = StrokeCap.round;

    final dotPaint = Paint()..color = progressColor;

    canvas.drawLine(
      Offset(center.dx - 5.0, center.dy + 5.0),
      Offset(center.dx + 5.0, center.dy - 5.0),
      symbolPaint,
    );
    canvas.drawCircle(Offset(center.dx - 4.5, center.dy - 4.5), 1.5, dotPaint);
    canvas.drawCircle(Offset(center.dx + 4.5, center.dy + 4.5), 1.5, dotPaint);
  }

  @override
  bool shouldRepaint(covariant _LoanProgressArcPainter oldDelegate) =>
      oldDelegate.animation != animation ||
      oldDelegate.trackColor != trackColor ||
      oldDelegate.progressColor != progressColor ||
      oldDelegate.isDeterminate != isDeterminate;
}
