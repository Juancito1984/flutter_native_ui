import 'package:flutter/widgets.dart';

import '../../utils/native_ui_helpers.dart';

/// Animación nativa de Pin de Mapa Emitiendo Pulso de Radar GPS.
class NativeRadarPin extends StatefulWidget {
  final double size;
  final Color pinColor;
  final Color pulseColor;
  final Duration duration;
  final String? semanticLabel;
  final bool animate;
  final bool repeat;
  final VoidCallback? onCompleted;

  const NativeRadarPin({
    super.key,
    this.size = 56.0,
    this.pinColor = const Color(0xFFD32F2F),
    this.pulseColor = const Color(0xFFEF5350),
    this.duration = const Duration(milliseconds: 1600),
    this.semanticLabel,
    this.animate = true,
    this.repeat = true,
    this.onCompleted,
  });

  @override
  State<NativeRadarPin> createState() => _NativeRadarPinState();
}

class _NativeRadarPinState extends State<NativeRadarPin>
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
  void didUpdateWidget(covariant NativeRadarPin oldWidget) {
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
          painter: _RadarPinPainter(
            animation: _controller,
            pinColor: widget.pinColor,
            pulseColor: widget.pulseColor,
          ),
        ),
      ),
    );
  }
}

class _RadarPinPainter extends CustomPainter {
  static final Path _pinPath = Path()
    ..moveTo(12.0, 3.0)
    ..cubicTo(8.5, 3.0, 6.0, 5.5, 6.0, 9.0)
    ..cubicTo(6.0, 13.5, 12.0, 19.5, 12.0, 19.5)
    ..cubicTo(12.0, 19.5, 18.0, 13.5, 18.0, 9.0)
    ..cubicTo(18.0, 5.5, 15.5, 3.0, 12.0, 3.0)
    ..close();

  final Animation<double> animation;
  final Color pinColor;
  final Color pulseColor;

  _RadarPinPainter({
    required this.animation,
    required this.pinColor,
    required this.pulseColor,
  }) : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    final progress = animation.value;
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    // Ground Radar Wave
    final r = 2.0 + progress * 10.0;
    final alpha = (1.0 - progress).clamp(0.0, 1.0);

    final wavePaint = Paint()
      ..color = pulseColor.withValues(alpha: alpha)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6
      ..isAntiAlias = true;

    canvas.drawOval(
      Rect.fromLTRB(12.0 - r, 19.5 - (r * 0.4), 12.0 + r, 19.5 + (r * 0.4)),
      wavePaint,
    );

    // Map Pin
    final pinPaint = Paint()
      ..color = pinColor
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    canvas.drawPath(_pinPath, pinPaint);

    // Inner Dot
    canvas.drawCircle(
      const Offset(12.0, 9.0),
      2.0,
      Paint()..color = const Color(0xFFFFFFFF),
    );
  }

  @override
  bool shouldRepaint(covariant _RadarPinPainter oldDelegate) =>
      oldDelegate.animation != animation ||
      oldDelegate.pinColor != pinColor ||
      oldDelegate.pulseColor != pulseColor;
}
