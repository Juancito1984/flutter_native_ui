import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import '../../theme/native_ui_theme.dart';
import '../../utils/native_ui_helpers.dart';

/// Animación nativa de microsoldadura con punta térmica incandescente y vapor de flux (60-120 FPS).
class NativeSolderingHeat extends StatefulWidget {
  final double size;
  final Color? ironColor;
  final Color? heatColor;
  final Duration duration;
  final String? semanticLabel;
  final bool animate;
  final bool repeat;
  final VoidCallback? onCompleted;

  const NativeSolderingHeat({
    super.key,
    this.size = 56.0,
    this.ironColor,
    this.heatColor,
    this.duration = const Duration(milliseconds: 1800),
    this.semanticLabel,
    this.animate = true,
    this.repeat = true,
    this.onCompleted,
  });

  @override
  State<NativeSolderingHeat> createState() => _NativeSolderingHeatState();
}

class _NativeSolderingHeatState extends State<NativeSolderingHeat>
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
  void didUpdateWidget(covariant NativeSolderingHeat oldWidget) {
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
    final palette = (widget.ironColor == null || widget.heatColor == null)
        ? NativeUiTheme.resolve(context)
        : null;

    final ironColor = widget.ironColor ??
        (palette!.isDark ? palette.onSurface : const Color(0xFF37474F));
    final heatColor = widget.heatColor ??
        (palette!.isDark ? const Color(0xFFFF7043) : const Color(0xFFF4511E));

    return wrapWithSemantics(
      semanticLabel: widget.semanticLabel,
      child: RepaintBoundary(
        child: CustomPaint(
          size: Size(widget.size, widget.size),
          willChange: true,
          painter: _SolderingHeatPainter(
            animation: _controller,
            ironColor: ironColor,
            heatColor: heatColor,
          ),
        ),
      ),
    );
  }
}

class _SolderingHeatPainter extends CustomPainter {
  static final RRect _pcbBaseRRect = RRect.fromRectAndRadius(
    const Rect.fromLTWH(6.0, 42.0, 44.0, 8.0),
    const Radius.circular(2.5),
  );

  static final Path _ironHandlePath = Path()
    ..moveTo(37.0, 8.0)
    ..lineTo(45.5, 16.5)
    ..lineTo(31.5, 30.5)
    ..lineTo(23.0, 22.0)
    ..close();

  static final Path _ironTipPath = Path()
    ..moveTo(24.5, 23.5)
    ..lineTo(30.0, 29.0)
    ..lineTo(20.5, 37.5)
    ..lineTo(16.0, 40.2)
    ..lineTo(18.5, 35.5)
    ..close();

  final Animation<double> animation;
  final Color ironColor;
  final Color heatColor;

  _SolderingHeatPainter({
    required this.animation,
    required this.ironColor,
    required this.heatColor,
  }) : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    final progress = animation.value;
    final scale = size.width / 56.0;
    canvas.scale(scale, scale);

    // Base de placa PCB con pista y pad de estaño
    final pcbFill = Paint()
      ..color = ironColor.withValues(alpha: 0.14)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;
    final pcbStroke = Paint()
      ..color = ironColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    canvas.drawRRect(_pcbBaseRRect, pcbFill);
    canvas.drawRRect(_pcbBaseRRect, pcbStroke);

    // Pad de soldadura bajo la punta (x=16, y=42)
    final glowPulse = 0.5 + 0.5 * math.sin(progress * math.pi * 2);
    canvas.drawCircle(
      const Offset(16.0, 41.2),
      4.5 + glowPulse * 4.0,
      Paint()
        ..color = heatColor.withValues(alpha: 0.18 + glowPulse * 0.22)
        ..style = PaintingStyle.fill
        ..isAntiAlias = true,
    );
    canvas.drawOval(
      const Rect.fromLTWH(12.25, 40.1, 7.5, 3.4),
      Paint()
        ..color = heatColor
        ..style = PaintingStyle.fill
        ..isAntiAlias = true,
    );

    // Movimiento sutil del cautín al apoyar sobre el pad
    final bob = math.sin(progress * math.pi * 2) * 1.4;
    canvas.save();
    canvas.translate(bob, -bob);

    canvas.drawPath(_ironHandlePath, pcbFill);
    canvas.drawPath(_ironHandlePath, pcbStroke);

    canvas.drawPath(
      _ironTipPath,
      Paint()
        ..color = heatColor.withValues(alpha: 0.28)
        ..style = PaintingStyle.fill
        ..isAntiAlias = true,
    );
    canvas.drawPath(
      _ironTipPath,
      Paint()
        ..color = heatColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.9
        ..strokeJoin = StrokeJoin.round
        ..isAntiAlias = true,
    );
    canvas.restore();

    // Dos volutas ascendentes de vapor / flux
    for (int i = 0; i < 2; i++) {
      final phase = (progress + i * 0.5) % 1.0;
      final smokeY = 35.0 - phase * 22.0;
      final smokeX = 12.5 + (i * 5.0) + math.sin(phase * math.pi * 2) * 2.5;
      final alpha = (math.sin(phase * math.pi) * 0.65).clamp(0.0, 1.0);

      final smokePaint = Paint()
        ..color = heatColor.withValues(alpha: alpha)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.8
        ..strokeCap = StrokeCap.round
        ..isAntiAlias = true;

      final wisp = Path()
        ..moveTo(smokeX, smokeY)
        ..quadraticBezierTo(
            smokeX - 2.4, smokeY - 3.5, smokeX + 1.0, smokeY - 7.0);
      canvas.drawPath(wisp, smokePaint);
    }
  }

  @override
  bool shouldRepaint(covariant _SolderingHeatPainter oldDelegate) =>
      oldDelegate.animation != animation ||
      oldDelegate.ironColor != ironColor ||
      oldDelegate.heatColor != heatColor;
}
