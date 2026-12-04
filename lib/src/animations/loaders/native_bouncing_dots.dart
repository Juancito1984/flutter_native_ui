import 'dart:math' as math;
import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Animación de puntos saltarines para indicador de carga o escritura.
class NativeBouncingDots extends StatefulWidget {
  final double size;
  final Color? color;
  final Duration duration;
  final String? semanticLabel;
  final bool animate;
  final bool repeat;
  final VoidCallback? onCompleted;

  const NativeBouncingDots({
    super.key,
    this.size = 10.0,
    this.color,
    this.duration = const Duration(milliseconds: 1200),
    this.semanticLabel,
    this.animate = true,
    this.repeat = true,
    this.onCompleted,
  });

  @override
  State<NativeBouncingDots> createState() => _NativeBouncingDotsState();
}

class _NativeBouncingDotsState extends State<NativeBouncingDots>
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
      reducedMotionValue: 0.0,
    );
  }

  @override
  void didUpdateWidget(covariant NativeBouncingDots oldWidget) {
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
        reducedMotionValue: 0.0,
      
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
    final dotColor = widget.color ?? NativeUiTheme.resolve(context).primary;

    return wrapWithSemantics(
      semanticLabel: widget.semanticLabel,
      child: RepaintBoundary(
        child: CustomPaint(
          size: Size(widget.size * 4.8, widget.size),
          willChange: true,
          painter: _BouncingDotsPainter(
            animation: _controller,
            dotSize: widget.size,
            color: dotColor,
          ),
        ),
      ),
    );
  }
}

class _BouncingDotsPainter extends CustomPainter {
  final Animation<double> animation;
  final double dotSize;
  final Color color;

  _BouncingDotsPainter({
    required this.animation,
    required this.dotSize,
    required this.color,
  }) : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final radius = dotSize / 2;
    final slotWidth = dotSize * 1.6;
    final baseY = size.height / 2;
    final phaseBase = animation.value * 2 * math.pi;

    for (int i = 0; i < 3; i++) {
      final delay = i * 0.2;
      final val = math.sin(phaseBase - delay);
      final dy = -math.max(0.0, val) * dotSize;
      final cx = slotWidth * i + slotWidth / 2;
      canvas.drawCircle(Offset(cx, baseY + dy), radius, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _BouncingDotsPainter oldDelegate) =>
      oldDelegate.animation != animation ||
      oldDelegate.dotSize != dotSize ||
      oldDelegate.color != color;
}
