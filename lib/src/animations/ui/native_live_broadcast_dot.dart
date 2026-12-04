import 'package:flutter/widgets.dart';

import '../../utils/native_ui_helpers.dart';

/// Animación nativa de indicador "EN VIVO / LIVE" con ondas concéntricas expansivas (60-120 FPS).
class NativeLiveBroadcastDot extends StatefulWidget {
  final double size;
  final Color color;
  final Duration duration;
  final String? semanticLabel;
  final bool animate;
  final bool repeat;
  final VoidCallback? onCompleted;

  const NativeLiveBroadcastDot({
    super.key,
    this.size = 24.0,
    this.color = const Color(0xFFE53935),
    this.duration = const Duration(milliseconds: 1400),
    this.semanticLabel,
    this.animate = true,
    this.repeat = true,
    this.onCompleted,
  });

  @override
  State<NativeLiveBroadcastDot> createState() => _NativeLiveBroadcastDotState();
}

class _NativeLiveBroadcastDotState extends State<NativeLiveBroadcastDot>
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
  void didUpdateWidget(covariant NativeLiveBroadcastDot oldWidget) {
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
    return wrapWithSemantics(
      semanticLabel: widget.semanticLabel,
      child: RepaintBoundary(
        child: CustomPaint(
          size: Size(widget.size, widget.size),
          willChange: true,
          painter: _LiveBroadcastDotPainter(
            animation: _controller,
            color: widget.color,
          ),
        ),
      ),
    );
  }
}

class _LiveBroadcastDotPainter extends CustomPainter {
  final Animation<double> animation;
  final Color color;

  _LiveBroadcastDotPainter({
    required this.animation,
    required this.color,
  }) : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    final progress = animation.value;
    final center = Offset(size.width / 2, size.height / 2);
    final maxRadius = size.width * 0.48;
    final coreRadius = size.width * 0.2;

    // Dos ondas expansivas desfasadas 50%
    for (int i = 0; i < 2; i++) {
      final wave = (progress + i * 0.5) % 1.0;
      final curved = Curves.easeOut.transform(wave);
      final radius = coreRadius + (maxRadius - coreRadius) * curved;
      final alpha = (1.0 - curved).clamp(0.0, 1.0) * 0.6;

      canvas.drawCircle(
        center,
        radius,
        Paint()
          ..color = color.withValues(alpha: alpha)
          ..style = PaintingStyle.stroke
          ..strokeWidth = (size.width * 0.08).clamp(1.2, 3.0)
          ..isAntiAlias = true,
      );
    }

    // Núcleo sólido brillante "LIVE"
    canvas.drawCircle(
      center,
      coreRadius,
      Paint()
        ..color = color
        ..style = PaintingStyle.fill
        ..isAntiAlias = true,
    );
  }

  @override
  bool shouldRepaint(covariant _LiveBroadcastDotPainter oldDelegate) =>
      oldDelegate.animation != animation || oldDelegate.color != color;
}
