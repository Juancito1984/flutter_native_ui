import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Animación de ondas expansivas de pulso/radar.
class NativePulseRipple extends StatefulWidget {
  final double size;
  final Color? color;
  final Duration duration;
  final String? semanticLabel;
  final bool animate;
  final bool repeat;
  final VoidCallback? onCompleted;

  const NativePulseRipple({
    super.key,
    this.size = 60.0,
    this.color,
    this.duration = const Duration(milliseconds: 1500),
    this.semanticLabel,
    this.animate = true,
    this.repeat = true,
    this.onCompleted,
  });

  @override
  State<NativePulseRipple> createState() => _NativePulseRippleState();
}

class _NativePulseRippleState extends State<NativePulseRipple>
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
    );
  }

  @override
  void didUpdateWidget(covariant NativePulseRipple oldWidget) {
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
    final rippleColor = widget.color ?? NativeUiTheme.resolve(context).primary;

    return wrapWithSemantics(
      semanticLabel: widget.semanticLabel,
      child: RepaintBoundary(
        child: CustomPaint(
          size: Size(widget.size, widget.size),
          willChange: true,
          painter: _PulseRipplePainter(
            animation: _controller,
            color: rippleColor,
          ),
        ),
      ),
    );
  }
}

class _PulseRipplePainter extends CustomPainter {
  final Animation<double> animation;
  final Color color;

  _PulseRipplePainter({
    required this.animation,
    required this.color,
  }) : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    final progress = animation.value;
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width / 2) * progress;
    final opacity = (1.0 - progress).clamp(0.0, 1.0);

    if (radius > 0) {
      final fillPaint = Paint()
        ..color = color.withValues(alpha: opacity * 0.4)
        ..style = PaintingStyle.fill
        ..isAntiAlias = true;
      canvas.drawCircle(center, radius, fillPaint);

      final borderPaint = Paint()
        ..color = color.withValues(alpha: opacity)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5
        ..isAntiAlias = true;
      canvas.drawCircle(center, radius, borderPaint);
    }

    final corePaint = Paint()
      ..color = color
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;
    canvas.drawCircle(center, size.width * 0.125, corePaint);
  }

  @override
  bool shouldRepaint(covariant _PulseRipplePainter oldDelegate) =>
      oldDelegate.animation != animation || oldDelegate.color != color;
}
