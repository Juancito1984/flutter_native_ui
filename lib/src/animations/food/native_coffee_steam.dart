import 'dart:math' as math;
import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Animación nativa de vapor de café caliente ascendente.
class NativeCoffeeSteam extends StatefulWidget {
  final double size;
  final Color? cupColor;
  final Color? steamColor;
  final Duration duration;
  final String? semanticLabel;
  final bool animate;
  final bool repeat;
  final VoidCallback? onCompleted;

  const NativeCoffeeSteam({
    super.key,
    this.size = 48.0,
    this.cupColor,
    this.steamColor,
    this.duration = const Duration(milliseconds: 2000),
    this.semanticLabel,
    this.animate = true,
    this.repeat = true,
    this.onCompleted,
  });

  @override
  State<NativeCoffeeSteam> createState() => _NativeCoffeeSteamState();
}

class _NativeCoffeeSteamState extends State<NativeCoffeeSteam>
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
  void didUpdateWidget(covariant NativeCoffeeSteam oldWidget) {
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
    final palette = (widget.cupColor == null || widget.steamColor == null)
        ? NativeUiTheme.resolve(context)
        : null;

    final primaryCup = widget.cupColor ??
        (palette!.isDark ? palette.onSurface : const Color(0xFF6D4C41));
    final activeSteam = widget.steamColor ??
        (palette!.isDark ? palette.primary : const Color(0xFFBCAAA4));

    return wrapWithSemantics(
      semanticLabel: widget.semanticLabel,
      child: RepaintBoundary(
        child: CustomPaint(
          size: Size(widget.size, widget.size),
          willChange: true,
          painter: _CoffeeSteamPainter(
            animation: _controller,
            cupColor: primaryCup,
            steamColor: activeSteam,
          ),
        ),
      ),
    );
  }
}

class _CoffeeSteamPainter extends CustomPainter {
  static final Path _cupPath = Path()
    ..moveTo(4, 11)
    ..lineTo(17, 11)
    ..lineTo(15.5, 20)
    ..cubicTo(15.5, 22, 5.5, 22, 5.5, 20)
    ..close();

  static final Path _handlePath = Path()
    ..moveTo(16, 13)
    ..cubicTo(20, 13, 20, 18, 15.5, 18);

  final Animation<double> animation;
  final Color cupColor;
  final Color steamColor;

  _CoffeeSteamPainter({
    required this.animation,
    required this.cupColor,
    required this.steamColor,
  }) : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    final progress = animation.value;
    final scale = size.width / 24.0;
    canvas.scale(scale, scale);

    final cupPaint = Paint()
      ..color = cupColor
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final handlePaint = Paint()
      ..color = cupColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0;

    canvas.drawPath(_cupPath, cupPaint);
    canvas.drawPath(_handlePath, handlePaint);

    // Animated Steam Lines
    final steamPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4
      ..strokeCap = StrokeCap.round;

    void drawSteam(double x, double delay) {
      final t = (progress + delay) % 1.0;
      final yOffset = 10.0 - (t * 8.0);
      final alpha = math.sin(t * math.pi).clamp(0.0, 1.0);

      steamPaint.color = steamColor.withValues(alpha: alpha);

      final steamPath = Path()
        ..moveTo(x, yOffset)
        ..cubicTo(x - 1, yOffset - 2, x + 1, yOffset - 4, x, yOffset - 6);
      canvas.drawPath(steamPath, steamPaint);
    }

    drawSteam(7.0, 0.0);
    drawSteam(11.0, 0.33);
    drawSteam(14.0, 0.66);
  }

  @override
  bool shouldRepaint(covariant _CoffeeSteamPainter oldDelegate) =>
      oldDelegate.animation != animation ||
      oldDelegate.cupColor != cupColor ||
      oldDelegate.steamColor != steamColor;
}
