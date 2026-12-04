import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import '../../utils/native_ui_helpers.dart';

/// Animación nativa de destellos generativos de IA orbitando un núcleo central (60–120 FPS).
class NativeAiSparkleReveal extends StatefulWidget {
  final double size;
  final Color primaryColor;
  final Color accentColor;
  final Duration duration;
  final String? semanticLabel;
  final bool animate;
  final bool repeat;
  final VoidCallback? onCompleted;

  const NativeAiSparkleReveal({
    super.key,
    this.size = 56.0,
    this.primaryColor = const Color(0xFF4285F4),
    this.accentColor = const Color(0xFF9B72CB),
    this.duration = const Duration(milliseconds: 2000),
    this.semanticLabel,
    this.animate = true,
    this.repeat = true,
    this.onCompleted,
  });

  @override
  State<NativeAiSparkleReveal> createState() => _NativeAiSparkleRevealState();
}

class _NativeAiSparkleRevealState extends State<NativeAiSparkleReveal>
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
  void didUpdateWidget(covariant NativeAiSparkleReveal oldWidget) {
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
          painter: _AiSparkleRevealPainter(
            animation: _controller,
            primaryColor: widget.primaryColor,
            accentColor: widget.accentColor,
          ),
        ),
      ),
    );
  }
}

class _AiSparkleRevealPainter extends CustomPainter {
  final Animation<double> animation;
  final Color primaryColor;
  final Color accentColor;

  _AiSparkleRevealPainter({
    required this.animation,
    required this.primaryColor,
    required this.accentColor,
  }) : super(repaint: animation);

  static Path _starPath(double radius) => Path()
    ..moveTo(0.0, -radius)
    ..cubicTo(0.0, -radius * 0.42, radius * 0.42, 0.0, radius, 0.0)
    ..cubicTo(radius * 0.42, 0.0, 0.0, radius * 0.42, 0.0, radius)
    ..cubicTo(0.0, radius * 0.42, -radius * 0.42, 0.0, -radius, 0.0)
    ..cubicTo(-radius * 0.42, 0.0, 0.0, -radius * 0.42, 0.0, -radius)
    ..close();

  static final Path _mainStar = _starPath(6.8);
  static final Path _miniStar = _starPath(2.4);

  @override
  void paint(Canvas canvas, Size size) {
    final t = animation.value;
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final shader = LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [primaryColor, accentColor],
    ).createShader(const Rect.fromLTWH(-7, -7, 14, 14));

    final breathe = 0.88 + 0.14 * math.sin(t * 2 * math.pi);

    canvas.save();
    canvas.translate(11.0, 12.6);
    canvas.scale(breathe);
    canvas.drawPath(
      _mainStar,
      Paint()
        ..shader = shader
        ..style = PaintingStyle.fill
        ..isAntiAlias = true,
    );
    canvas.restore();

    const satellites = [
      (Offset(18.2, 6.2), 0.0),
      (Offset(19.0, 17.6), 0.35),
      (Offset(5.2, 6.6), 0.65),
    ];

    for (final (pos, offset) in satellites) {
      final pulse = 0.35 + 0.65 * (0.5 + 0.5 * math.sin((t + offset) * 2 * math.pi));
      canvas.save();
      canvas.translate(pos.dx, pos.dy);
      canvas.scale(pulse);
      canvas.drawPath(
        _miniStar,
        Paint()
          ..color = accentColor.withValues(alpha: 0.4 + 0.6 * pulse)
          ..style = PaintingStyle.fill
          ..isAntiAlias = true,
      );
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(covariant _AiSparkleRevealPainter oldDelegate) =>
      oldDelegate.animation != animation ||
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.accentColor != accentColor;
}
