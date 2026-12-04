import 'dart:math' as math;
import 'package:flutter/widgets.dart';

import '../../utils/native_ui_helpers.dart';

/// Animación nativa de IA Generando / Pensando con órbitas giratorias.
class NativeAiThinkingOrbit extends StatefulWidget {
  final double size;
  final Color primaryColor;
  final Color accentColor;
  final Duration duration;
  final String? semanticLabel;
  final bool animate;
  final bool repeat;
  final VoidCallback? onCompleted;

  const NativeAiThinkingOrbit({
    super.key,
    this.size = 56.0,
    this.primaryColor = const Color(0xFF7B2CBF),
    this.accentColor = const Color(0xFF00F5D4),
    this.duration = const Duration(milliseconds: 2000),
    this.semanticLabel,
    this.animate = true,
    this.repeat = true,
    this.onCompleted,
  });

  @override
  State<NativeAiThinkingOrbit> createState() => _NativeAiThinkingOrbitState();
}

class _NativeAiThinkingOrbitState extends State<NativeAiThinkingOrbit>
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
  void didUpdateWidget(covariant NativeAiThinkingOrbit oldWidget) {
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
          painter: _AiThinkingOrbitPainter(
            animation: _controller,
            primaryColor: widget.primaryColor,
            accentColor: widget.accentColor,
          ),
        ),
      ),
    );
  }
}

class _AiThinkingOrbitPainter extends CustomPainter {
  final Animation<double> animation;
  final Color primaryColor;
  final Color accentColor;

  _AiThinkingOrbitPainter({
    required this.animation,
    required this.primaryColor,
    required this.accentColor,
  }) : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    final progress = animation.value;
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2.6;

    final centerPaint = Paint()
      ..color = primaryColor
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    // Glowing Center Core
    canvas.drawCircle(center, radius * 0.4, centerPaint);

    final angle = progress * 2 * math.pi;

    final orbitPaint = Paint()
      ..color = accentColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0
      ..isAntiAlias = true;

    final accentDotPaint = Paint()
      ..color = accentColor
      ..isAntiAlias = true;

    // Orbit Ring 1
    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.rotate(angle);
    canvas.drawOval(
      Rect.fromLTRB(-radius, -radius * 0.4, radius, radius * 0.4),
      orbitPaint,
    );
    canvas.drawCircle(Offset(radius, 0), 3.5, accentDotPaint);
    canvas.restore();

    // Orbit Ring 2 (Crossed)
    orbitPaint.color = primaryColor.withValues(alpha: 0.8);
    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.rotate(-angle * 1.5);
    canvas.drawOval(
      Rect.fromLTRB(-radius * 0.4, -radius, radius * 0.4, radius),
      orbitPaint,
    );
    canvas.drawCircle(Offset(0, -radius), 3.0, centerPaint);
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _AiThinkingOrbitPainter oldDelegate) =>
      oldDelegate.animation != animation ||
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.accentColor != accentColor;
}
