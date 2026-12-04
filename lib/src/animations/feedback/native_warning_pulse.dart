import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import '../../utils/native_ui_helpers.dart';

/// Animación nativa de advertencia crítica con pulso de alerta y triángulo redondeado (60–120 FPS).
class NativeWarningPulse extends StatefulWidget {
  final double size;
  final Color color;
  final Duration duration;
  final String? semanticLabel;
  final bool animate;
  final bool repeat;
  final VoidCallback? onCompleted;

  const NativeWarningPulse({
    super.key,
    this.size = 56.0,
    this.color = const Color(0xFFFF8F00),
    this.duration = const Duration(milliseconds: 1400),
    this.semanticLabel,
    this.animate = true,
    this.repeat = true,
    this.onCompleted,
  });

  @override
  State<NativeWarningPulse> createState() => _NativeWarningPulseState();
}

class _NativeWarningPulseState extends State<NativeWarningPulse>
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
  void didUpdateWidget(covariant NativeWarningPulse oldWidget) {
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
          painter: _WarningPulsePainter(
            animation: _controller,
            color: widget.color,
          ),
        ),
      ),
    );
  }
}

class _WarningPulsePainter extends CustomPainter {
  final Animation<double> animation;
  final Color color;

  _WarningPulsePainter({
    required this.animation,
    required this.color,
  }) : super(repaint: animation);

  static final Path _trianglePath = Path()
    ..moveTo(0.0, -7.8)
    ..lineTo(8.2, 6.2)
    ..cubicTo(8.7, 7.0, 8.1, 8.0, 7.1, 8.0)
    ..lineTo(-7.1, 8.0)
    ..cubicTo(-8.1, 8.0, -8.7, 7.0, -8.2, 6.2)
    ..close();

  @override
  void paint(Canvas canvas, Size size) {
    final t = animation.value;
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    // Halo expansivo
    final haloScale = 1.0 + t * 0.35;
    final haloAlpha = (1.0 - t) * 0.45;
    canvas.save();
    canvas.translate(12.0, 12.5);
    canvas.scale(haloScale);
    canvas.drawPath(
      _trianglePath,
      Paint()
        ..color = color.withValues(alpha: haloAlpha)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5
        ..strokeJoin = StrokeJoin.round
        ..isAntiAlias = true,
    );
    canvas.restore();

    // Triángulo principal
    final bounce = 1.0 + math.sin(t * 2 * math.pi) * 0.05;
    canvas.save();
    canvas.translate(12.0, 12.5);
    canvas.scale(bounce);
    canvas.drawPath(
      _trianglePath,
      Paint()
        ..color = color.withValues(alpha: 0.16)
        ..style = PaintingStyle.fill
        ..isAntiAlias = true,
    );
    canvas.drawPath(
      _trianglePath,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.75
        ..strokeJoin = StrokeJoin.round
        ..isAntiAlias = true,
    );

    // Signo de exclamación
    canvas.drawLine(
      const Offset(0.0, -2.5),
      const Offset(0.0, 2.2),
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.9
        ..strokeCap = StrokeCap.round
        ..isAntiAlias = true,
    );
    canvas.drawCircle(
      const Offset(0.0, 4.9),
      1.05,
      Paint()
        ..color = color
        ..isAntiAlias = true,
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _WarningPulsePainter oldDelegate) =>
      oldDelegate.animation != animation || oldDelegate.color != color;
}
