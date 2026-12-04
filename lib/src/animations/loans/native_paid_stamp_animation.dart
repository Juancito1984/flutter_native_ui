import 'dart:math' as math;
import 'package:flutter/widgets.dart';

import '../../utils/native_ui_helpers.dart';

/// Animación nativa de sello de "PAGADO" / "CANCELADO" con impacto y rotación para préstamos liquidados.
class NativePaidStampAnimation extends StatefulWidget {
  final double size;
  final Color stampColor;
  final Duration duration;
  final String? semanticLabel;
  final bool animate;
  final bool repeat;
  final VoidCallback? onCompleted;

  const NativePaidStampAnimation({
    super.key,
    this.size = 64.0,
    this.stampColor = const Color(0xFF2E7D32),
    this.duration = const Duration(milliseconds: 2200),
    this.semanticLabel,
    this.animate = true,
    this.repeat = true,
    this.onCompleted,
  });

  @override
  State<NativePaidStampAnimation> createState() =>
      _NativePaidStampAnimationState();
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
    );
    _controller.addStatusListener(_handleStatusChange);
  }

  NativeAnimationMode get _effectiveMode =>
      widget.repeat ? NativeAnimationMode.repeat : NativeAnimationMode.forward;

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
      reducedMotionValue: 0.6,
    );
  }

  @override
  void didUpdateWidget(covariant NativePaidStampAnimation oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.duration != widget.duration ||
        oldWidget.animate != widget.animate ||
        oldWidget.repeat != widget.repeat) {
      syncNativeAnimationController(
        controller: _controller,
        duration: widget.duration,
        disableAnimations: MediaQuery.disableAnimationsOf(context),
        mode: _effectiveMode,
        animate: widget.animate,
        modeChanged: oldWidget.repeat != widget.repeat,
        reducedMotionValue: 0.6,
      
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
          painter: _PaidStampPainter(
            animation: _controller,
            stampColor: widget.stampColor,
          ),
        ),
      ),
    );
  }
}

class _PaidStampPainter extends CustomPainter {
  static final RRect _stampRRect = RRect.fromRectAndRadius(
    Rect.fromCenter(center: Offset.zero, width: 50.0, height: 26.0),
    const Radius.circular(4.0),
  );
  static final RRect _innerRRect = RRect.fromRectAndRadius(
    Rect.fromCenter(center: Offset.zero, width: 44.0, height: 20.0),
    const Radius.circular(2.5),
  );
  static final Path _paidLettersPath = Path()
    // P
    ..moveTo(-16, -5)
    ..lineTo(-16, 5)
    ..moveTo(-16, -5)
    ..lineTo(-12, -5)
    ..arcToPoint(const Offset(-12, 0), radius: const Radius.circular(2.5))
    ..lineTo(-16, 0)
    // A
    ..moveTo(-8, 5)
    ..lineTo(-5, -5)
    ..lineTo(-2, 5)
    ..moveTo(-7, 1)
    ..lineTo(-3, 1)
    // I
    ..moveTo(3, -5)
    ..lineTo(3, 5)
    // D
    ..moveTo(8, -5)
    ..lineTo(8, 5)
    ..moveTo(8, -5)
    ..lineTo(11, -5)
    ..arcToPoint(const Offset(11, 5), radius: const Radius.circular(4.5))
    ..lineTo(8, 5);

  final Animation<double> animation;
  final Color stampColor;

  _PaidStampPainter({
    required this.animation,
    required this.stampColor,
  }) : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    final progress = animation.value;
    final scale = size.width / 64.0;
    canvas.scale(scale, scale);

    // Animación de impacto: de 0.0 a 0.25 aparece cayendo con escala
    // De 0.25 a 0.85 se queda estampado fijo con brillo
    // De 0.85 a 1.0 se desvanece suavemente para el loop
    double stampScale = 1.0;
    double alpha = 1.0;

    if (progress < 0.25) {
      final t = progress / 0.25;
      stampScale = 1.6 - (0.6 * t);
      alpha = t.clamp(0.0, 1.0);
    } else if (progress > 0.85) {
      alpha = ((1.0 - progress) / 0.15).clamp(0.0, 1.0);
    }

    canvas.save();
    canvas.translate(32.0, 32.0);
    canvas.rotate(-15.0 * math.pi / 180.0);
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

    canvas.drawRRect(_stampRRect, fillPaint);
    canvas.drawRRect(_stampRRect, borderPaint);

    // Doble borde interno fino
    canvas.drawRRect(_innerRRect, borderPaint..strokeWidth = 1.2);

    // Letras "PAID" dibujadas vectorialmente
    final letterPaint = Paint()
      ..color = stampColor.withValues(alpha: alpha)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0
      ..strokeCap = StrokeCap.square;

    canvas.drawPath(_paidLettersPath, letterPaint);

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _PaidStampPainter oldDelegate) =>
      oldDelegate.animation != animation ||
      oldDelegate.stampColor != stampColor;
}
