import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Animación nativa de metrónomo oscilante con pulso visual en cada tiempo (60-120 FPS).
class NativeMetronomeSwing extends StatefulWidget {
  final double size;
  final Color? bodyColor;
  final Color? pendulumColor;
  final Duration duration;
  final String? semanticLabel;
  final bool animate;
  final bool repeat;
  final VoidCallback? onCompleted;

  const NativeMetronomeSwing({
    super.key,
    this.size = 56.0,
    this.bodyColor,
    this.pendulumColor,
    this.duration = const Duration(milliseconds: 1200),
    this.semanticLabel,
    this.animate = true,
    this.repeat = true,
    this.onCompleted,
  });

  @override
  State<NativeMetronomeSwing> createState() => _NativeMetronomeSwingState();
}

class _NativeMetronomeSwingState extends State<NativeMetronomeSwing>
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
      reducedMotionValue: 0.25,
    );
  }

  @override
  void didUpdateWidget(covariant NativeMetronomeSwing oldWidget) {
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
        reducedMotionValue: 0.25,
      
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
    final palette = (widget.bodyColor == null || widget.pendulumColor == null)
        ? NativeUiTheme.resolve(context)
        : null;

    final bodyColor = widget.bodyColor ??
        (palette!.isDark ? palette.onSurface : const Color(0xFF37474F));
    final pendulumColor = widget.pendulumColor ??
        (palette!.isDark ? palette.primary : const Color(0xFFE53935));

    return wrapWithSemantics(
      semanticLabel: widget.semanticLabel,
      child: RepaintBoundary(
        child: CustomPaint(
          size: Size(widget.size, widget.size),
          willChange: true,
          painter: _MetronomeSwingPainter(
            animation: _controller,
            bodyColor: bodyColor,
            pendulumColor: pendulumColor,
          ),
        ),
      ),
    );
  }
}

class _MetronomeSwingPainter extends CustomPainter {
  static final Path _bodyPath = Path()
    ..moveTo(21.5, 9.0)
    ..lineTo(34.5, 9.0)
    ..lineTo(44.5, 45.0)
    ..quadraticBezierTo(45.0, 48.0, 42.0, 48.0)
    ..lineTo(14.0, 48.0)
    ..quadraticBezierTo(11.0, 48.0, 11.5, 45.0)
    ..close();

  static const Offset _pivot = Offset(28.0, 39.0);

  final Animation<double> animation;
  final Color bodyColor;
  final Color pendulumColor;

  _MetronomeSwingPainter({
    required this.animation,
    required this.bodyColor,
    required this.pendulumColor,
  }) : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    final progress = animation.value;
    final scale = size.width / 56.0;
    canvas.scale(scale, scale);

    final bodyFill = Paint()
      ..color = bodyColor.withValues(alpha: 0.1)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;
    final bodyStroke = Paint()
      ..color = bodyColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.4
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    // Caja del metrónomo
    canvas.drawPath(_bodyPath, bodyFill);
    canvas.drawPath(_bodyPath, bodyStroke);
    canvas.drawLine(
      const Offset(16.0, 39.0),
      const Offset(40.0, 39.0),
      bodyStroke..strokeWidth = 2.0,
    );

    // Oscilación armónica del péndulo (-34° a +34°)
    final swingSin = math.sin(progress * math.pi * 2);
    final angle = -math.pi / 2 + swingSin * 0.6;
    final tip = Offset(
      _pivot.dx + math.cos(angle) * 28.0,
      _pivot.dy + math.sin(angle) * 28.0,
    );
    final weightPos = Offset(
      _pivot.dx + math.cos(angle) * 19.0,
      _pivot.dy + math.sin(angle) * 19.0,
    );

    // Destello de beat en los extremos de oscilación
    final beatIntensity = (swingSin.abs() - 0.85).clamp(0.0, 0.15) / 0.15;
    if (beatIntensity > 0.0) {
      canvas.drawCircle(
        weightPos,
        4.5 + beatIntensity * 4.5,
        Paint()
          ..color = pendulumColor.withValues(alpha: beatIntensity * 0.35)
          ..style = PaintingStyle.fill
          ..isAntiAlias = true,
      );
    }

    // Varilla y pesa del péndulo
    canvas.drawLine(
      _pivot,
      tip,
      Paint()
        ..color = pendulumColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.6
        ..strokeCap = StrokeCap.round
        ..isAntiAlias = true,
    );
    canvas.drawCircle(
      weightPos,
      3.6,
      Paint()
        ..color = pendulumColor
        ..style = PaintingStyle.fill
        ..isAntiAlias = true,
    );
    canvas.drawCircle(
      _pivot,
      2.6,
      Paint()
        ..color = bodyColor
        ..style = PaintingStyle.fill
        ..isAntiAlias = true,
    );
  }

  @override
  bool shouldRepaint(covariant _MetronomeSwingPainter oldDelegate) =>
      oldDelegate.animation != animation ||
      oldDelegate.bodyColor != bodyColor ||
      oldDelegate.pendulumColor != pendulumColor;
}
