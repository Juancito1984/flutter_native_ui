import 'dart:math' as math;
import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Animación nativa de Indicador de Escritura ("Escribiendo...").
class NativeTypingIndicator extends StatefulWidget {
  final double size;
  final Color? dotColor;
  final Duration duration;
  final String? semanticLabel;
  final bool animate;
  final bool repeat;
  final VoidCallback? onCompleted;

  const NativeTypingIndicator({
    super.key,
    this.size = 36.0,
    this.dotColor,
    this.duration = const Duration(milliseconds: 1200),
    this.semanticLabel,
    this.animate = true,
    this.repeat = true,
    this.onCompleted,
  });

  @override
  State<NativeTypingIndicator> createState() => _NativeTypingIndicatorState();
}

class _NativeTypingIndicatorState extends State<NativeTypingIndicator>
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
  void didUpdateWidget(covariant NativeTypingIndicator oldWidget) {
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
    final color = widget.dotColor ?? NativeUiTheme.resolve(context).primary;

    return wrapWithSemantics(
      semanticLabel: widget.semanticLabel,
      child: RepaintBoundary(
        child: CustomPaint(
          size: Size(widget.size * 2.2, widget.size),
          willChange: true,
          painter: _TypingIndicatorPainter(
            animation: _controller,
            color: color,
          ),
        ),
      ),
    );
  }
}

class _TypingIndicatorPainter extends CustomPainter {
  final Animation<double> animation;
  final Color color;

  _TypingIndicatorPainter({
    required this.animation,
    required this.color,
  }) : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    final progress = animation.value;
    final dotRadius = size.height * 0.18;
    final cy = size.height / 2;

    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    for (int i = 0; i < 3; i++) {
      final cx = size.width * (0.2 + i * 0.3);
      final delay = i * 0.2;
      final t = (progress - delay) % 1.0;
      final dy = cy - math.sin(t * math.pi) * (size.height * 0.25);

      canvas.drawCircle(
        Offset(cx, dy.clamp(0.0, size.height)),
        dotRadius,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _TypingIndicatorPainter oldDelegate) =>
      oldDelegate.animation != animation || oldDelegate.color != color;
}
