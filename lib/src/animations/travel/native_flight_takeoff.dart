import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Animación nativa de avión despegando sobre horizonte.
class NativeFlightTakeoff extends StatefulWidget {
  final double size;
  final Color? planeColor;
  final Duration duration;
  final String? semanticLabel;
  final bool animate;
  final bool repeat;
  final VoidCallback? onCompleted;

  const NativeFlightTakeoff({
    super.key,
    this.size = 48.0,
    this.planeColor,
    this.duration = const Duration(milliseconds: 2000),
    this.semanticLabel,
    this.animate = true,
    this.repeat = true,
    this.onCompleted,
  });

  @override
  State<NativeFlightTakeoff> createState() => _NativeFlightTakeoffState();
}

class _NativeFlightTakeoffState extends State<NativeFlightTakeoff>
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
  void didUpdateWidget(covariant NativeFlightTakeoff oldWidget) {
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
    final palette =
        widget.planeColor == null ? NativeUiTheme.resolve(context) : null;
    final color = widget.planeColor ??
        (palette!.isDark ? palette.onSurface : const Color(0xFF1E88E5));

    return wrapWithSemantics(
      semanticLabel: widget.semanticLabel,
      child: RepaintBoundary(
        child: CustomPaint(
          size: Size(widget.size, widget.size),
          willChange: true,
          painter: _FlightTakeoffPainter(
            animation: _controller,
            planeColor: color,
          ),
        ),
      ),
    );
  }
}

class _FlightTakeoffPainter extends CustomPainter {
  // Sleek jetliner silhouette pointing straight UP (-y) in local space.
  static final Path _planePath = Path()
    ..moveTo(0.0, -5.6)
    ..cubicTo(1.0, -5.6, 1.35, -4.0, 1.35, -1.6)
    ..lineTo(6.2, 1.4)
    ..lineTo(6.2, 2.7)
    ..lineTo(1.35, 1.3)
    ..lineTo(1.2, 3.8)
    ..lineTo(3.0, 5.1)
    ..lineTo(3.0, 6.0)
    ..lineTo(0.0, 5.1)
    ..lineTo(-3.0, 6.0)
    ..lineTo(-3.0, 5.1)
    ..lineTo(-1.2, 3.8)
    ..lineTo(-1.35, 1.3)
    ..lineTo(-6.2, 2.7)
    ..lineTo(-6.2, 1.4)
    ..lineTo(-1.35, -1.6)
    ..cubicTo(-1.35, -4.0, -1.0, -5.6, 0.0, -5.6)
    ..close();

  final Animation<double> animation;
  final Color planeColor;

  _FlightTakeoffPainter({
    required this.animation,
    required this.planeColor,
  }) : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    final progress = animation.value;
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final runwayPaint = Paint()
      ..color = planeColor.withValues(alpha: 0.35)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5
      ..strokeCap = StrokeCap.round
      ..isAntiAlias = true;

    // Ground Runway Horizon Line
    canvas.drawLine(
      const Offset(2.0, 21.0),
      const Offset(22.0, 21.0),
      runwayPaint,
    );

    // Smooth takeoff curve: accelerates along runway then lifts off upward-right.
    const startX = 4.2;
    const spanX = 15.6;
    const startY = 18.4;
    const liftY = 12.6;
    const curveExp = 1.45;

    final px = startX + progress * spanX;
    final py = startY - math.pow(progress, curveExp).toDouble() * liftY;

    // Subtle trailing flight path arc behind the plane.
    if (progress > 0.06) {
      final trailPaint = Paint()
        ..color = planeColor.withValues(alpha: 0.25)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.15
        ..strokeCap = StrokeCap.round
        ..isAntiAlias = true;

      final trailStart = math.max(0.0, progress - 0.35);
      final trailMid = (trailStart + progress) / 2.0;
      final sx = startX + trailStart * spanX;
      final sy = startY - math.pow(trailStart, curveExp).toDouble() * liftY;
      final mx = startX + trailMid * spanX;
      final my = startY - math.pow(trailMid, curveExp).toDouble() * liftY;

      final trailPath = Path()
        ..moveTo(sx, sy)
        ..quadraticBezierTo(mx, my, px, py);
      canvas.drawPath(trailPath, trailPaint);
    }

    // Exact tangent angle so nose aligns with the climb trajectory.
    final dy = -liftY *
        curveExp *
        math.pow(progress.clamp(0.02, 1.0), curveExp - 1.0).toDouble();
    final headingAngle = math.pi / 2.0 + math.atan2(dy, spanX);

    canvas.save();
    canvas.translate(px, py);
    canvas.rotate(headingAngle);
    canvas.scale(0.82, 0.82);

    final planePaint = Paint()
      ..color = planeColor
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    canvas.drawPath(_planePath, planePaint);
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _FlightTakeoffPainter oldDelegate) =>
      oldDelegate.animation != animation ||
      oldDelegate.planeColor != planeColor;
}
