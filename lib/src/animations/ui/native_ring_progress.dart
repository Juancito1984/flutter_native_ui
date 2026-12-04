import 'dart:math' as math;
import 'package:flutter/widgets.dart';

import '../../utils/native_ui_helpers.dart';

/// Animación nativa de Anillo de Progreso Circular con Degradado.
class NativeRingProgress extends StatefulWidget {
  final double size;
  final Color primaryColor;
  final Color secondaryColor;
  final Duration duration;
  final String? semanticLabel;
  final bool animate;
  final bool repeat;
  final VoidCallback? onCompleted;

  /// Progreso determinado opcional entre `0.0` y `1.0`.
  /// Cuando es `null`, la animación gira de forma continua indeterminada.
  final double? progress;

  const NativeRingProgress({
    super.key,
    this.size = 56.0,
    this.primaryColor = const Color(0xFF00E676),
    this.secondaryColor = const Color(0xFF2979FF),
    this.duration = const Duration(milliseconds: 2000),
    this.semanticLabel,
    this.animate = true,
    this.repeat = true,
    this.onCompleted,
    this.progress,
  });

  @override
  State<NativeRingProgress> createState() => _NativeRingProgressState();
}

class _NativeRingProgressState extends State<NativeRingProgress>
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
      targetValue: widget.progress,
    );
  }

  @override
  void didUpdateWidget(covariant NativeRingProgress oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.duration != widget.duration ||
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
          painter: _RingProgressPainter(
            animation: _controller,
            primaryColor: widget.primaryColor,
            secondaryColor: widget.secondaryColor,
            isDeterminate: widget.progress != null,
          ),
        ),
      ),
    );
  }
}

class _RingProgressPainter extends CustomPainter {
  final Animation<double> animation;
  final Color primaryColor;
  final Color secondaryColor;
  final bool isDeterminate;

  Size? _cachedSize;
  Shader? _cachedShader;

  _RingProgressPainter({
    required this.animation,
    required this.primaryColor,
    required this.secondaryColor,
    required this.isDeterminate,
  }) : super(repaint: animation);

  Shader _shaderFor(Size size, Rect rect) {
    if (_cachedSize == size && _cachedShader != null) {
      return _cachedShader!;
    }
    _cachedSize = size;
    _cachedShader = SweepGradient(
      colors: [primaryColor, secondaryColor, primaryColor],
      transform: const GradientRotation(-math.pi / 2),
    ).createShader(rect);
    return _cachedShader!;
  }

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width - 8.0) / 2;
    final rect = Rect.fromCircle(center: center, radius: radius);

    final trackPaint = Paint()
      ..color = primaryColor.withValues(alpha: 0.15)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 6.0
      ..isAntiAlias = true;

    canvas.drawCircle(center, radius, trackPaint);

    final sweepAngle = animation.value * 2 * math.pi;

    final ringPaint = Paint()
      ..shader = _shaderFor(size, rect)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 6.0
      ..strokeCap = StrokeCap.round
      ..isAntiAlias = true;

    canvas.drawArc(
      rect,
      -math.pi / 2,
      sweepAngle,
      false,
      ringPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _RingProgressPainter oldDelegate) =>
      oldDelegate.animation != animation ||
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.secondaryColor != secondaryColor ||
      oldDelegate.isDeterminate != isDeterminate;
}
